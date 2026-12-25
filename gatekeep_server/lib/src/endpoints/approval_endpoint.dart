import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../services/agent_key_service.dart';
import '../services/audit_service.dart';
import '../services/gate_coordinator.dart';
import '../services/seed_service.dart';

/// Authenticated RPC + WebSocket streaming endpoint powering the Gatekeep
/// Flutter command center.
class ApprovalEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Streams live [ActionEvent] updates (new pending cards, approvals, denials,
  /// auto-blocks, expiries) over Serverpod WebSockets.
  Stream<ActionEvent> watchRequests(Session session) async* {
    final stream = session.messages.createStream<ActionEvent>(
      GateCoordinator.eventsChannel,
    );
    await for (final event in stream) {
      yield event;
    }
  }

  /// Lists all currently pending approval requests (newest first).
  Future<List<ActionRequest>> listPending(Session session) async {
    return ActionRequest.db.find(
      session,
      where: (t) => t.status.equals(ActionStatus.pending),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Lists recent action requests with optional status/agent filters.
  Future<List<ActionRequest>> listRequests(
    Session session, {
    ActionStatus? status,
    String? agentName,
    int limit = 100,
  }) async {
    final safeLimit = limit.clamp(1, 500);
    final rows = await ActionRequest.db.find(
      session,
      where: (t) {
        if (status != null && agentName != null && agentName.trim().isNotEmpty) {
          return t.status.equals(status) &
              t.agentName.equals(agentName.trim());
        }
        if (status != null) {
          return t.status.equals(status);
        }
        if (agentName != null && agentName.trim().isNotEmpty) {
          return t.agentName.equals(agentName.trim());
        }
        return Constant.bool(true);
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
    );
    return rows;
  }

  /// Returns dashboard KPI counters.
  Future<DashboardStats> getStats(Session session) async {
    return GateCoordinator.getDashboardStats(session);
  }

  /// Approves or denies a pending action request, notifies waiting agents,
  /// cancels the FutureCall timer, and appends a hash-chained audit record.
  Future<ActionRequest> decide(
    Session session,
    int requestId,
    bool approve,
    String? reason,
  ) async {
    var actor = 'human:operator';
    try {
      final profile = await session.authenticated?.userProfile(session);
      if (profile?.email != null && profile!.email!.isNotEmpty) {
        actor = 'human:${profile.email}';
      } else if (profile?.userName != null && profile!.userName!.isNotEmpty) {
        actor = 'human:${profile.userName}';
      }
    } catch (_) {
      // Fallback actor label if profile lookup is unavailable.
    }

    return GateCoordinator.decide(
      session,
      requestId: requestId,
      approve: approve,
      actor: actor,
      reason: reason,
    );
  }

  /// Lists append-only hash-chained audit entries (newest first).
  /// Never exposes update or delete methods.
  Future<List<AuditEntry>> listAudit(
    Session session, {
    int? requestId,
    int limit = 150,
  }) async {
    final safeLimit = limit.clamp(1, 500);
    return AuditEntry.db.find(
      session,
      where: requestId == null
          ? null
          : (t) => t.requestId.equals(requestId),
      orderBy: (t) => t.id.desc(),
      limit: safeLimit,
    );
  }

  /// Cryptographically verifies the SHA-256 hash chain across all audit rows.
  Future<AuditVerificationResult> verifyAuditChain(Session session) async {
    return AuditService.verifyChain(session);
  }

  // --- Policy CRUD ---

  /// Lists all policies ordered by evaluation priority.
  Future<List<Policy>> listPolicies(Session session) async {
    return Policy.db.find(
      session,
      orderBy: (t) => t.priority,
    );
  }

  /// Creates a new policy or updates an existing policy.
  Future<Policy> savePolicy(Session session, Policy policy) async {
    final now = DateTime.now().toUtc();
    if (policy.name.trim().isEmpty || policy.toolPattern.trim().isEmpty) {
      throw GatekeepException(
        code: 'INVALID_POLICY',
        message: 'Policy name and tool pattern are required.',
      );
    }

    final normalized = policy.copyWith(
      name: policy.name.trim(),
      description: policy.description.trim(),
      toolPattern: policy.toolPattern.trim(),
      matchKeywords: policy.matchKeywords.trim(),
      riskLevel: policy.riskLevel.clamp(1, 100),
      timeoutSeconds: policy.timeoutSeconds.clamp(10, 3600),
      priority: policy.priority.clamp(1, 1000),
      updatedAt: now,
    );

    if (normalized.id == null) {
      return Policy.db.insertRow(session, normalized.copyWith(createdAt: now));
    }
    return Policy.db.updateRow(session, normalized);
  }

  /// Deletes a policy rule.
  Future<void> deletePolicy(Session session, int policyId) async {
    final existing = await Policy.db.findById(session, policyId);
    if (existing == null) return;
    await Policy.db.deleteRow(session, existing);
  }

  // --- Agent API Key management ---

  /// Lists registered agent API keys (`keyHash` is `scope=serverOnly`).
  Future<List<AgentKey>> listAgentKeys(Session session) async {
    return AgentKey.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Creates a new hashed agent API key and returns the raw key ONCE.
  Future<CreatedAgentKey> createAgentKey(
    Session session,
    String agentName,
  ) async {
    if (agentName.trim().isEmpty) {
      throw GatekeepException(
        code: 'INVALID_AGENT_NAME',
        message: 'Agent name is required.',
      );
    }
    return AgentKeyService.createKey(session, agentName: agentName);
  }

  /// Revokes (disables) or re-activates an agent API key.
  Future<AgentKey> setAgentKeyActive(
    Session session,
    int keyId,
    bool isActive,
  ) async {
    final existing = await AgentKey.db.findById(session, keyId);
    if (existing == null) {
      throw GatekeepException(
        code: 'NOT_FOUND',
        message: 'Agent key #$keyId not found.',
      );
    }
    return AgentKey.db.updateRow(
      session,
      existing.copyWith(isActive: isActive),
    );
  }

  /// Returns the demo agent name for display hints in the Simulator / Keys UI.
  Future<String> getDemoAgentName(Session session) async {
    return SeedService.demoAgentName;
  }

  // --- Built-in Simulator (so judges can test without a terminal!) ---

  /// Triggers a simulated AI agent action through the exact same real pipeline
  /// (`PolicyEngine` -> `AuditService` -> `FutureCall` -> `Stream`).
  ///
  /// Presets: `safe_read`, `risky_refund`, `delete_users`, `drop_orders`,
  /// `external_email`, `prod_deploy`, or `custom`.
  Future<SimulationResult> simulateAction(
    Session session, {
    required String preset,
    String? customAgent,
    String? customTool,
    String? customPayloadJson,
  }) async {
    final (agent, tool, payload) = switch (preset) {
      'safe_read' => (
          'analytics-bot',
          'sql.execute',
          jsonEncode({
            'query': 'SELECT id, status, total_inr FROM orders LIMIT 25',
            'database': 'analytics_replica',
          }),
        ),
      'risky_refund' => (
          'billing-bot',
          'stripe.refund',
          jsonEncode({
            'order_id': 'ORD-98421',
            'customer': 'rahul.sharma@customer.in',
            'amount': 25000,
            'currency': 'INR',
            'reason': 'Duplicate payment reported by chat user',
          }),
        ),
      'delete_users' => (
          'cleanup-agent',
          'sql.execute',
          jsonEncode({
            'query':
                "DELETE FROM users WHERE last_login < '2024-01-01' AND plan = 'free'",
            'database': 'production',
          }),
        ),
      'drop_orders' => (
          'rogue-sql-bot',
          'sql.execute',
          jsonEncode({
            'query': 'DROP TABLE orders;',
            'database': 'production',
            'note': 'Attempting schema cleanup',
          }),
        ),
      'external_email' => (
          'outreach-bot',
          'gmail.send_email',
          jsonEncode({
            'to': 'vendor-billing@external-corp.io',
            'subject': 'Urgent Wire Transfer Details & Customer Export',
            'attachment': 'q4_customers.csv',
          }),
        ),
      'prod_deploy' => (
          'release-agent',
          'deploy.service',
          jsonEncode({
            'service': 'payments-api',
            'environment': 'production',
            'version': 'v4.12.0-hotfix',
          }),
        ),
      _ => (
          (customAgent?.trim().isNotEmpty ?? false)
              ? customAgent!.trim()
              : 'custom-agent',
          (customTool?.trim().isNotEmpty ?? false)
              ? customTool!.trim()
              : 'sql.execute',
          (customPayloadJson?.trim().isNotEmpty ?? false)
              ? customPayloadJson!.trim()
              : '{}',
        ),
    };

    final req = await GateCoordinator.submitAction(
      session,
      agentName: agent,
      toolName: tool,
      payloadJson: payload,
      isSimulated: true,
      waitForDecision: false,
    );

    final message = switch (req.status) {
      ActionStatus.autoAllowed => '200 OK — Auto-allowed by policy.',
      ActionStatus.autoBlocked => '403 Forbidden — Auto-blocked by policy.',
      ActionStatus.pending =>
        'Pending human decision — check the Approval Queue!',
      _ => req.status.name,
    };

    return SimulationResult(
      requestId: req.id!,
      status: req.status,
      humanSummary: req.humanSummary,
      riskScore: req.riskScore,
      matchedPolicyName: req.matchedPolicyName,
      message: message,
      expiresAt: req.expiresAt,
    );
  }
}
