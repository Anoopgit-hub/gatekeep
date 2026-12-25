import 'dart:async';
import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../generated/serverpod.dart' as gen;
import 'audit_service.dart';
import 'policy_engine.dart';

/// Core orchestrator connecting the HTTP gateway, in-app Simulator,
/// PolicyEngine, AuditService, FutureCall expiry timers, and live WebSocket
/// streams via `session.messages`.
///
/// NOTE: [_waiters] stores in-memory [Completer]s for holding open agent HTTP
/// connections on a single server instance (Serverpod Cloud starter plan).
/// For horizontal multi-instance deployments, replace [_waiters] with a
/// Redis-backed pub/sub wake-up channel.
class GateCoordinator {
  static const String eventsChannel = 'gatekeep_action_events';

  /// Active HTTP connections waiting for a human decision or timer expiry.
  static final Map<int, Completer<ActionRequest>> _waiters = {};

  /// FutureCall identifier prefix so human decisions can cancel pending timers.
  static String expiryIdentifier(int requestId) => 'expire-request-$requestId';

  /// Processes an incoming AI agent action request end-to-end.
  ///
  /// When [waitForDecision] is true (used by `POST /gate/v1/actions`), this
  /// method suspends until a human approves/denies or the FutureCall expires.
  static Future<ActionRequest> submitAction(
    Session session, {
    required String agentName,
    required String toolName,
    required String payloadJson,
    bool isSimulated = false,
    bool waitForDecision = false,
  }) async {
    final normalizedPayload = _normalizeJson(payloadJson);
    final eval = await PolicyEngine.evaluate(
      session,
      agentName: agentName,
      toolName: toolName,
      payloadJson: normalizedPayload,
    );

    final now = DateTime.now().toUtc();
    final initialStatus = switch (eval.decision) {
      PolicyDecision.autoAllow => ActionStatus.autoAllowed,
      PolicyDecision.autoBlock => ActionStatus.autoBlocked,
      PolicyDecision.requireApproval => ActionStatus.pending,
    };

    final expiresAt = initialStatus == ActionStatus.pending
        ? now.add(Duration(seconds: eval.timeoutSeconds))
        : null;

    final saved = await ActionRequest.db.insertRow(
      session,
      ActionRequest(
        agentName: agentName,
        toolName: toolName,
        payloadJson: normalizedPayload,
        humanSummary: eval.humanSummary,
        matchedPolicyName: eval.matchedPolicyName,
        riskScore: eval.riskScore,
        status: initialStatus,
        createdAt: now,
        expiresAt: expiresAt,
        decidedAt: initialStatus == ActionStatus.pending ? null : now,
        decidedBy: initialStatus == ActionStatus.pending ? null : 'system:policy_engine',
        decisionReason: initialStatus == ActionStatus.pending
            ? null
            : eval.matchedReasons.join('; '),
        isSimulated: isSimulated,
      ),
    );

    final requestId = saved.id!;

    // 1. Append tamper-evident audit entries.
    await AuditService.log(
      session,
      requestId: requestId,
      eventType: 'request_received',
      actor: isSimulated ? 'simulator:$agentName' : 'agent:$agentName',
      detail: {
        'tool': toolName,
        'riskScore': eval.riskScore,
        'simulated': isSimulated,
      },
    );

    await AuditService.log(
      session,
      requestId: requestId,
      eventType: 'policy_matched',
      actor: 'system:policy_engine',
      detail: {
        'policy': eval.matchedPolicyName ?? 'fail-safe-default',
        'decision': eval.decision.name,
        'reasons': eval.matchedReasons,
      },
    );

    final outcomeEvent = switch (initialStatus) {
      ActionStatus.autoAllowed => 'auto_allowed',
      ActionStatus.autoBlocked => 'auto_blocked',
      _ => 'approval_requested',
    };

    await AuditService.log(
      session,
      requestId: requestId,
      eventType: outcomeEvent,
      actor: 'system:policy_engine',
      detail: {
        'status': initialStatus.name,
        if (expiresAt != null) 'expiresAt': expiresAt.toIso8601String(),
        if (expiresAt != null) 'timeoutSeconds': eval.timeoutSeconds,
      },
    );

    // 2. If approval is required, register persistent FutureCall timer.
    if (initialStatus == ActionStatus.pending) {
      await _scheduleExpiry(
        session,
        requestId: requestId,
        delay: Duration(seconds: eval.timeoutSeconds),
      );
    }

    // 3. Broadcast immediately to all connected Flutter dashboard clients.
    await _broadcast(session, outcomeEvent, saved);

    if (!waitForDecision || initialStatus != ActionStatus.pending) {
      return saved;
    }

    // 4. Hold the agent's HTTP connection open until human decides or expires.
    final completer = Completer<ActionRequest>();
    _waiters[requestId] = completer;

    try {
      // Safety ceiling slightly beyond the FutureCall timer so HTTP never hangs forever.
      return await completer.future.timeout(
        Duration(seconds: eval.timeoutSeconds + 15),
        onTimeout: () async {
          final latest = await ActionRequest.db.findById(session, requestId);
          if (latest != null && latest.status != ActionStatus.pending) {
            return latest;
          }
          return await expire(session, requestId) ?? saved;
        },
      );
    } finally {
      _waiters.remove(requestId);
    }
  }

  /// Applies a human Approve / Deny decision to a pending request.
  static Future<ActionRequest> decide(
    Session session, {
    required int requestId,
    required bool approve,
    required String actor,
    String? reason,
  }) async {
    final existing = await ActionRequest.db.findById(session, requestId);
    if (existing == null) {
      throw GatekeepException(
        code: 'NOT_FOUND',
        message: 'Action request #$requestId does not exist.',
      );
    }
    if (existing.status != ActionStatus.pending) {
      throw GatekeepException(
        code: 'ALREADY_DECIDED',
        message:
            'Action request #$requestId is already ${existing.status.name}.',
      );
    }

    final newStatus = approve ? ActionStatus.approved : ActionStatus.denied;
    final cleanReason = reason?.trim();
    final updated = await ActionRequest.db.updateRow(
      session,
      existing.copyWith(
        status: newStatus,
        decidedAt: DateTime.now().toUtc(),
        decidedBy: actor,
        decisionReason: (cleanReason != null && cleanReason.isNotEmpty)
            ? cleanReason
            : (approve ? 'Approved by human operator' : 'Blocked by Human'),
      ),
    );

    final eventType = approve ? 'approved' : 'denied';
    await AuditService.log(
      session,
      requestId: requestId,
      eventType: eventType,
      actor: actor,
      detail: {
        'status': newStatus.name,
        'reason': updated.decisionReason,
      },
    );

    // Cancel pending persistent FutureCall timer (best effort).
    try {
      await session.serverpod.futureCalls.cancel(expiryIdentifier(requestId));
    } catch (_) {
      // Timer may already be executing or removed.
    }

    await _broadcast(session, eventType, updated);

    final waiter = _waiters.remove(requestId);
    if (waiter != null && !waiter.isCompleted) {
      waiter.complete(updated);
    }

    return updated;
  }

  /// Expires a pending request when its persistent [ExpireRequestFutureCall] fires.
  /// Idempotent so restarts or retries never duplicate audit entries.
  static Future<ActionRequest?> expire(Session session, int requestId) async {
    final existing = await ActionRequest.db.findById(session, requestId);
    if (existing == null || existing.status != ActionStatus.pending) {
      return existing;
    }

    final updated = await ActionRequest.db.updateRow(
      session,
      existing.copyWith(
        status: ActionStatus.expired,
        decidedAt: DateTime.now().toUtc(),
        decidedBy: 'system:future_call',
        decisionReason: 'Approval request timed out and was auto-rejected.',
      ),
    );

    await AuditService.log(
      session,
      requestId: requestId,
      eventType: 'expired',
      actor: 'system:future_call',
      detail: {
        'status': ActionStatus.expired.name,
        'reason': updated.decisionReason,
      },
    );

    await _broadcast(session, 'expired', updated);

    final waiter = _waiters.remove(requestId);
    if (waiter != null && !waiter.isCompleted) {
      waiter.complete(updated);
    }

    return updated;
  }

  /// Computes dashboard KPI counters directly from PostgreSQL.
  static Future<DashboardStats> getDashboardStats(Session session) async {
    final pending = await ActionRequest.db.count(
      session,
      where: (t) => t.status.equals(ActionStatus.pending),
    );
    final approved = await ActionRequest.db.count(
      session,
      where: (t) => t.status.equals(ActionStatus.approved),
    );
    final denied = await ActionRequest.db.count(
      session,
      where: (t) => t.status.equals(ActionStatus.denied),
    );
    final expired = await ActionRequest.db.count(
      session,
      where: (t) => t.status.equals(ActionStatus.expired),
    );
    final autoAllowed = await ActionRequest.db.count(
      session,
      where: (t) => t.status.equals(ActionStatus.autoAllowed),
    );
    final autoBlocked = await ActionRequest.db.count(
      session,
      where: (t) => t.status.equals(ActionStatus.autoBlocked),
    );
    return DashboardStats(
      pending: pending,
      approved: approved,
      denied: denied,
      expired: expired,
      autoAllowed: autoAllowed,
      autoBlocked: autoBlocked,
      total: pending + approved + denied + expired + autoAllowed + autoBlocked,
    );
  }

  static Future<void> _scheduleExpiry(
    Session session, {
    required int requestId,
    required Duration delay,
  }) async {
    final pod = session.serverpod;
    if (pod is gen.Serverpod) {
      await pod.futureCalls
          .callWithDelay(delay, identifier: expiryIdentifier(requestId))
          .expireRequest
          .expire(requestId);
    }
  }

  static Future<void> _broadcast(
    Session session,
    String eventType,
    ActionRequest request,
  ) async {
    await session.messages.postMessage(
      eventsChannel,
      ActionEvent(
        eventType: eventType,
        request: request,
        timestamp: DateTime.now().toUtc(),
      ),
      scope: MessageScope.auto,
    );
  }

  static String _normalizeJson(String raw) {
    try {
      final decoded = jsonDecode(raw);
      return const JsonEncoder.withIndent('  ').convert(decoded);
    } catch (_) {
      return raw.trim();
    }
  }
}
