/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Append-only, hash-chained audit trail record (SHA-256 tamper-evident).
abstract class AuditEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditEntry._({
    this.id,
    required this.requestId,
    required this.eventType,
    required this.actor,
    required this.detailJson,
    DateTime? timestamp,
    required this.previousHash,
    required this.entryHash,
  }) : timestamp = timestamp ?? DateTime.now();

  factory AuditEntry({
    int? id,
    required int requestId,
    required String eventType,
    required String actor,
    required String detailJson,
    DateTime? timestamp,
    required String previousHash,
    required String entryHash,
  }) = _AuditEntryImpl;

  factory AuditEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditEntry(
      id: jsonSerialization['id'] as int?,
      requestId: jsonSerialization['requestId'] as int,
      eventType: jsonSerialization['eventType'] as String,
      actor: jsonSerialization['actor'] as String,
      detailJson: jsonSerialization['detailJson'] as String,
      timestamp: jsonSerialization['timestamp'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
      previousHash: jsonSerialization['previousHash'] as String,
      entryHash: jsonSerialization['entryHash'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int requestId;

  String eventType;

  String actor;

  String detailJson;

  DateTime timestamp;

  String previousHash;

  String entryHash;

  /// Returns a shallow copy of this [AuditEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditEntry copyWith({
    int? id,
    int? requestId,
    String? eventType,
    String? actor,
    String? detailJson,
    DateTime? timestamp,
    String? previousHash,
    String? entryHash,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditEntry',
      if (id != null) 'id': id,
      'requestId': requestId,
      'eventType': eventType,
      'actor': actor,
      'detailJson': detailJson,
      'timestamp': timestamp.toJson(),
      'previousHash': previousHash,
      'entryHash': entryHash,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditEntry',
      if (id != null) 'id': id,
      'requestId': requestId,
      'eventType': eventType,
      'actor': actor,
      'detailJson': detailJson,
      'timestamp': timestamp.toJson(),
      'previousHash': previousHash,
      'entryHash': entryHash,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditEntryImpl extends AuditEntry {
  _AuditEntryImpl({
    int? id,
    required int requestId,
    required String eventType,
    required String actor,
    required String detailJson,
    DateTime? timestamp,
    required String previousHash,
    required String entryHash,
  }) : super._(
         id: id,
         requestId: requestId,
         eventType: eventType,
         actor: actor,
         detailJson: detailJson,
         timestamp: timestamp,
         previousHash: previousHash,
         entryHash: entryHash,
       );

  /// Returns a shallow copy of this [AuditEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditEntry copyWith({
    Object? id = _Undefined,
    int? requestId,
    String? eventType,
    String? actor,
    String? detailJson,
    DateTime? timestamp,
    String? previousHash,
    String? entryHash,
  }) {
    return AuditEntry(
      id: id is int? ? id : this.id,
      requestId: requestId ?? this.requestId,
      eventType: eventType ?? this.eventType,
      actor: actor ?? this.actor,
      detailJson: detailJson ?? this.detailJson,
      timestamp: timestamp ?? this.timestamp,
      previousHash: previousHash ?? this.previousHash,
      entryHash: entryHash ?? this.entryHash,
    );
  }
}
