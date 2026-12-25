import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages SHA-256 hashed API keys used by AI agents calling `/gate/v1/actions`.
/// Raw keys are NEVER persisted in PostgreSQL.
class AgentKeyService {
  static final _random = Random.secure();

  /// Computes the SHA-256 hex hash of a raw API key.
  static String hashKey(String rawKey) {
    return sha256.convert(utf8.encode(rawKey.trim())).toString();
  }

  /// Generates a fresh random key prefixed with `gk_`.
  static String generateRawKey() {
    final bytes = List<int>.generate(20, (_) => _random.nextInt(256));
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return 'gk_$hex';
  }

  /// Extracts a safe non-secret prefix for display in the console UI.
  static String prefixOf(String rawKey) {
    if (rawKey.length <= 10) return '${rawKey.substring(0, 3)}...';
    return '${rawKey.substring(0, 10)}...';
  }

  /// Creates and stores a new hashed agent key, returning the raw key ONCE.
  static Future<CreatedAgentKey> createKey(
    Session session, {
    required String agentName,
    String? fixedRawKey,
  }) async {
    final rawKey = fixedRawKey ?? generateRawKey();
    final keyHash = hashKey(rawKey);
    final keyPrefix = prefixOf(rawKey);
    final now = DateTime.now().toUtc();

    final saved = await AgentKey.db.insertRow(
      session,
      AgentKey(
        agentName: agentName.trim(),
        keyPrefix: keyPrefix,
        keyHash: keyHash,
        createdAt: now,
        isActive: true,
      ),
    );

    return CreatedAgentKey(
      id: saved.id!,
      agentName: saved.agentName,
      keyPrefix: saved.keyPrefix,
      rawKey: rawKey,
      createdAt: saved.createdAt,
    );
  }

  /// Validates an incoming `X-Agent-Key` header against active hashed keys.
  static Future<AgentKey?> verifyKey(Session session, String? rawKey) async {
    if (rawKey == null || rawKey.trim().isEmpty) return null;
    final incomingHash = hashKey(rawKey);

    final record = await AgentKey.db.findFirstRow(
      session,
      where: (t) => t.keyHash.equals(incomingHash) & t.isActive.equals(true),
    );
    if (record == null) return null;

    final storedHash = record.keyHash;
    if (storedHash == null || !_constantTimeEquals(storedHash, incomingHash)) {
      return null;
    }

    // Best-effort update of lastUsedAt.
    try {
      await AgentKey.db.updateRow(
        session,
        record.copyWith(lastUsedAt: DateTime.now().toUtc()),
      );
    } catch (_) {
      // Do not fail authorization if telemetry update races.
    }
    return record;
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
