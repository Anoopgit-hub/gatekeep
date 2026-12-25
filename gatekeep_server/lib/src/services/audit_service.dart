import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Append-only, tamper-evident audit trail backed by a SHA-256 hash chain.
///
/// Each entry stores:
///   entryHash = SHA-256(previousHash | requestId | eventType | actor | detailJson | timestampMs)
///
/// Note: No update or delete endpoint is ever exposed for audit entries.
class AuditService {
  static const String genesisHash =
      '0000000000000000000000000000000000000000000000000000000000000000';

  /// Serializes inserts within this server instance so concurrent calls never
  /// fork the `previousHash` chain.
  static Future<void> _writeTail = Future.value();

  /// Computes a deterministic SHA-256 hash for an audit entry.
  static String computeHash({
    required String previousHash,
    required int requestId,
    required String eventType,
    required String actor,
    required String detailJson,
    required int timestampMs,
  }) {
    final canonical =
        '$previousHash|$requestId|$eventType|$actor|$detailJson|$timestampMs';
    return sha256.convert(utf8.encode(canonical)).toString();
  }

  /// Appends a new hash-chained entry to the `audit_entry` table.
  static Future<AuditEntry> log(
    Session session, {
    required int requestId,
    required String eventType,
    required String actor,
    required Map<String, dynamic> detail,
  }) {
    final completer = Completer<AuditEntry>();
    _writeTail = _writeTail.then((_) async {
      try {
        final previous = await AuditEntry.db.findFirstRow(
          session,
          orderBy: (t) => t.id.desc(),
        );
        final previousHash = previous?.entryHash ?? genesisHash;
        final timestampMs = DateTime.now().toUtc().millisecondsSinceEpoch;
        final timestamp = DateTime.fromMillisecondsSinceEpoch(
          timestampMs,
          isUtc: true,
        );
        final detailJson = jsonEncode(detail);
        final entryHash = computeHash(
          previousHash: previousHash,
          requestId: requestId,
          eventType: eventType,
          actor: actor,
          detailJson: detailJson,
          timestampMs: timestampMs,
        );
        final inserted = await AuditEntry.db.insertRow(
          session,
          AuditEntry(
            requestId: requestId,
            eventType: eventType,
            actor: actor,
            detailJson: detailJson,
            timestamp: timestamp,
            previousHash: previousHash,
            entryHash: entryHash,
          ),
        );
        completer.complete(inserted);
      } catch (e, st) {
        completer.completeError(e, st);
      }
    });
    return completer.future;
  }

  /// Recomputes every hash in the audit table and detects any tampering,
  /// reordering, deletion, or broken link.
  static Future<AuditVerificationResult> verifyChain(Session session) async {
    final entries = await AuditEntry.db.find(
      session,
      orderBy: (t) => t.id,
    );
    return verifyEntries(entries);
  }

  /// Pure verification helper (also used in unit tests).
  static AuditVerificationResult verifyEntries(List<AuditEntry> entries) {
    final now = DateTime.now().toUtc();
    if (entries.isEmpty) {
      return AuditVerificationResult(
        valid: true,
        totalEntries: 0,
        latestHash: genesisHash,
        verifiedAt: now,
      );
    }

    var expectedPrev = genesisHash;
    for (final entry in entries) {
      if (entry.previousHash != expectedPrev) {
        return AuditVerificationResult(
          valid: false,
          totalEntries: entries.length,
          brokenAtEntryId: entry.id,
          brokenReason:
              'Previous hash mismatch at entry #${entry.id}: chain link broken.',
          latestHash: entry.entryHash,
          verifiedAt: now,
        );
      }

      final recomputed = computeHash(
        previousHash: entry.previousHash,
        requestId: entry.requestId,
        eventType: entry.eventType,
        actor: entry.actor,
        detailJson: entry.detailJson,
        timestampMs: entry.timestamp.toUtc().millisecondsSinceEpoch,
      );

      if (entry.entryHash != recomputed) {
        return AuditVerificationResult(
          valid: false,
          totalEntries: entries.length,
          brokenAtEntryId: entry.id,
          brokenReason:
              'Content hash mismatch at entry #${entry.id}: record was modified.',
          latestHash: entry.entryHash,
          verifiedAt: now,
        );
      }

      expectedPrev = entry.entryHash;
    }

    return AuditVerificationResult(
      valid: true,
      totalEntries: entries.length,
      latestHash: expectedPrev,
      verifiedAt: now,
    );
  }
}
