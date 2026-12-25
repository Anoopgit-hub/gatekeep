import 'package:serverpod/serverpod.dart';

import '../services/gate_coordinator.dart';

/// Persistent database-backed timer that auto-rejects pending approval
/// requests when their timeout elapses — even across server restarts!
class ExpireRequestFutureCall extends FutureCall {
  /// Fires when [requestId] has waited longer than its policy timeout.
  Future<void> expire(Session session, int requestId) async {
    session.log('ExpireRequestFutureCall fired for request #$requestId');
    await GateCoordinator.expire(session, requestId);
  }
}
