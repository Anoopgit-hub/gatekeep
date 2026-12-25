import 'package:gatekeep_server/src/generated/protocol.dart';
import 'package:gatekeep_server/src/services/audit_service.dart';
import 'package:test/test.dart';

void main() {
  AuditEntry buildEntry({
    required int id,
    required int requestId,
    required String eventType,
    required String actor,
    required String detailJson,
    required int timestampMs,
    required String previousHash,
  }) {
    final hash = AuditService.computeHash(
      previousHash: previousHash,
      requestId: requestId,
      eventType: eventType,
      actor: actor,
      detailJson: detailJson,
      timestampMs: timestampMs,
    );
    return AuditEntry(
      id: id,
      requestId: requestId,
      eventType: eventType,
      actor: actor,
      detailJson: detailJson,
      timestamp: DateTime.fromMillisecondsSinceEpoch(timestampMs, isUtc: true),
      previousHash: previousHash,
      entryHash: hash,
    );
  }

  group('AuditService hash chain', () {
    test('verifies a valid sequential chain from genesis hash', () {
      final e1 = buildEntry(
        id: 1,
        requestId: 10,
        eventType: 'request_received',
        actor: 'agent:billing-bot',
        detailJson: '{"tool":"sql.execute"}',
        timestampMs: 1700000001000,
        previousHash: AuditService.genesisHash,
      );
      final e2 = buildEntry(
        id: 2,
        requestId: 10,
        eventType: 'denied',
        actor: 'human:admin@gatekeep.dev',
        detailJson: '{"reason":"Blocked by Human"}',
        timestampMs: 1700000005000,
        previousHash: e1.entryHash,
      );

      final result = AuditService.verifyEntries([e1, e2]);
      expect(result.valid, isTrue);
      expect(result.totalEntries, 2);
      expect(result.latestHash, e2.entryHash);
    });

    test('detects tampered payload content', () {
      final e1 = buildEntry(
        id: 1,
        requestId: 10,
        eventType: 'request_received',
        actor: 'agent:billing-bot',
        detailJson: '{"amount":25000}',
        timestampMs: 1700000001000,
        previousHash: AuditService.genesisHash,
      );
      final tampered = e1.copyWith(detailJson: '{"amount":250}');

      final result = AuditService.verifyEntries([tampered]);
      expect(result.valid, isFalse);
      expect(result.brokenAtEntryId, 1);
      expect(result.brokenReason, contains('modified'));
    });

    test('detects deleted middle entry (broken previousHash link)', () {
      final e1 = buildEntry(
        id: 1,
        requestId: 1,
        eventType: 'request_received',
        actor: 'agent:a',
        detailJson: '{}',
        timestampMs: 1700000001000,
        previousHash: AuditService.genesisHash,
      );
      final e2 = buildEntry(
        id: 2,
        requestId: 1,
        eventType: 'approval_requested',
        actor: 'system',
        detailJson: '{}',
        timestampMs: 1700000002000,
        previousHash: e1.entryHash,
      );
      final e3 = buildEntry(
        id: 3,
        requestId: 1,
        eventType: 'approved',
        actor: 'human:admin',
        detailJson: '{}',
        timestampMs: 1700000003000,
        previousHash: e2.entryHash,
      );

      // Simulate someone deleting row #2 from Postgres.
      final result = AuditService.verifyEntries([e1, e3]);
      expect(result.valid, isFalse);
      expect(result.brokenAtEntryId, 3);
      expect(result.brokenReason, contains('Previous hash mismatch'));
    });
  });
}
