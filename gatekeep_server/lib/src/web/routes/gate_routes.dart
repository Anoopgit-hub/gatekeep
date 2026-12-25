import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../../services/agent_key_service.dart';
import '../../services/gate_coordinator.dart';

/// Adds permissive CORS headers on `/gate/v1/**` so external agents, web tools,
/// and hackathon demos can call the HTTP gateway smoothly.
Handler gateCorsMiddleware(Handler next) {
  const corsHeaders = {
    'Access-Control-Allow-Origin': ['*'],
    'Access-Control-Allow-Methods': ['GET, POST, OPTIONS'],
    'Access-Control-Allow-Headers': ['Content-Type, X-Agent-Key, Authorization'],
  };

  return (Request request) async {
    if (request.method == Method.options) {
      return Response.noContent(headers: Headers.fromMap(corsHeaders));
    }
    final result = await next(request);
    if (result is Response) {
      return result.copyWith(
        headers: result.headers.transform((mh) {
          mh['Access-Control-Allow-Origin'] = ['*'];
          mh['Access-Control-Allow-Methods'] = ['GET, POST, OPTIONS'];
          mh['Access-Control-Allow-Headers'] = [
            'Content-Type, X-Agent-Key, Authorization',
          ];
        }),
      );
    }
    return result;
  };
}

/// Health endpoint for agents and deployment probes: `GET /gate/v1/health`.
class GateHealthRoute extends Route {
  GateHealthRoute() : super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final stats = await GateCoordinator.getDashboardStats(session);
    return _jsonResponse(200, {
      'service': 'gatekeep',
      'status': 'ok',
      'pending': stats.pending,
      'totalRequests': stats.total,
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    });
  }
}

/// Agent-facing HTTP gateway: `POST /gate/v1/actions`.
///
/// Expected headers:
///   `X-Agent-Key: gk_...`
/// Expected JSON body:
///   `{ "tool": "sql.execute", "payload": {...}, "agent": "billing-bot" }`
///   Optional: `"mode": "async"` to return `202 Accepted` immediately and poll
///   `GET /gate/v1/actions/:id`. Default holds the HTTP connection open!
class GateActionRoute extends Route {
  GateActionRoute() : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final rawKey = request.headers['X-Agent-Key']?.firstOrNull ??
        request.headers['x-agent-key']?.firstOrNull;
    final agentKey = await AgentKeyService.verifyKey(session, rawKey);
    if (agentKey == null) {
      return _jsonResponse(401, {
        'status': 'unauthorized',
        'error': 'Missing or invalid X-Agent-Key header.',
      });
    }

    final bodyText = await request.readAsString();
    Map<String, dynamic> body;
    try {
      final decoded = jsonDecode(bodyText);
      if (decoded is! Map) {
        return _jsonResponse(400, {
          'status': 'bad_request',
          'error': 'JSON body must be an object.',
        });
      }
      body = decoded.map((k, v) => MapEntry('$k', v));
    } catch (_) {
      return _jsonResponse(400, {
        'status': 'bad_request',
        'error': 'Invalid JSON payload.',
      });
    }

    final toolName = (body['tool'] ?? body['toolName'] ?? '').toString().trim();
    if (toolName.isEmpty) {
      return _jsonResponse(400, {
        'status': 'bad_request',
        'error': 'Field "tool" is required.',
      });
    }

    final agentName = (body['agent'] ?? body['agentName'] ?? agentKey.agentName)
        .toString()
        .trim();
    final rawPayload = body['payload'];
    final payloadJson = rawPayload is String
        ? rawPayload
        : jsonEncode(rawPayload ?? <String, dynamic>{});
    final asyncMode = body['mode'] == 'async' ||
        request.queryParameters.raw['async'] == 'true';

    final result = await GateCoordinator.submitAction(
      session,
      agentName: agentName.isEmpty ? agentKey.agentName : agentName,
      toolName: toolName,
      payloadJson: payloadJson,
      isSimulated: false,
      waitForDecision: !asyncMode,
    );

    if (asyncMode && result.status == ActionStatus.pending) {
      return _jsonResponse(202, _serializeOutcome(result));
    }

    final httpCode = _statusCodeFor(result.status);
    return _jsonResponse(httpCode, _serializeOutcome(result));
  }
}

/// Polling endpoint so AI agents can check status without holding a socket:
/// `GET /gate/v1/actions/:id`.
class GateActionStatusRoute extends Route {
  GateActionStatusRoute() : super(methods: {Method.get});

  static const _idParam = IntPathParam(#id);

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final rawKey = request.headers['X-Agent-Key']?.firstOrNull ??
        request.headers['x-agent-key']?.firstOrNull;
    final agentKey = await AgentKeyService.verifyKey(session, rawKey);
    if (agentKey == null) {
      return _jsonResponse(401, {
        'status': 'unauthorized',
        'error': 'Missing or invalid X-Agent-Key header.',
      });
    }

    int id;
    try {
      id = request.pathParameters.get(_idParam);
    } catch (_) {
      return _jsonResponse(400, {
        'status': 'bad_request',
        'error': 'Invalid action request id.',
      });
    }

    final record = await ActionRequest.db.findById(session, id);
    if (record == null) {
      return _jsonResponse(404, {
        'status': 'not_found',
        'error': 'Action request #$id not found.',
      });
    }

    return _jsonResponse(_statusCodeFor(record.status), _serializeOutcome(record));
  }
}

int _statusCodeFor(ActionStatus status) {
  return switch (status) {
    ActionStatus.autoAllowed => 200,
    ActionStatus.approved => 200,
    ActionStatus.autoBlocked => 403,
    ActionStatus.denied => 403,
    ActionStatus.expired => 408,
    ActionStatus.pending => 202,
  };
}

Map<String, dynamic> _serializeOutcome(ActionRequest req) {
  final externalStatus = switch (req.status) {
    ActionStatus.autoAllowed => 'approved',
    ActionStatus.approved => 'approved',
    ActionStatus.autoBlocked => 'blocked',
    ActionStatus.denied => 'blocked',
    ActionStatus.expired => 'expired',
    ActionStatus.pending => 'pending',
  };
  return {
    'requestId': req.id,
    'status': externalStatus,
    'actionStatus': req.status.name,
    'reason': req.decisionReason ??
        (req.status == ActionStatus.pending
            ? 'Awaiting human approval'
            : req.matchedPolicyName ?? ''),
    'riskScore': req.riskScore,
    'policy': req.matchedPolicyName,
    'summary': req.humanSummary,
    'decidedBy': req.decidedBy,
    'createdAt': req.createdAt.toUtc().toIso8601String(),
    'expiresAt': req.expiresAt?.toUtc().toIso8601String(),
    'decidedAt': req.decidedAt?.toUtc().toIso8601String(),
  };
}

Response _jsonResponse(int statusCode, Map<String, dynamic> data) {
  final body = Body.fromString(
    jsonEncode(data),
    mimeType: MimeType.json,
  );
  return switch (statusCode) {
    200 => Response.ok(body: body),
    400 => Response.badRequest(body: body),
    401 => Response.unauthorized(body: body),
    403 => Response.forbidden(body: body),
    404 => Response.notFound(body: body),
    _ => Response(statusCode, body: body),
  };
}
