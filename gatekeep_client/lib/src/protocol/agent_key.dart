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

/// Registered AI agent API key. Raw keys are never stored — only SHA-256 hashes.
abstract class AgentKey
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentKey._({
    this.id,
    required this.agentName,
    required this.keyPrefix,
    DateTime? createdAt,
    this.lastUsedAt,
    bool? isActive,
  }) : createdAt = createdAt ?? DateTime.now(),
       isActive = isActive ?? true;

  factory AgentKey({
    int? id,
    required String agentName,
    required String keyPrefix,
    DateTime? createdAt,
    DateTime? lastUsedAt,
    bool? isActive,
  }) = _AgentKeyImpl;

  factory AgentKey.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentKey(
      id: jsonSerialization['id'] as int?,
      agentName: jsonSerialization['agentName'] as String,
      keyPrefix: jsonSerialization['keyPrefix'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastUsedAt: jsonSerialization['lastUsedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastUsedAt'],
            ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String agentName;

  String keyPrefix;

  DateTime createdAt;

  DateTime? lastUsedAt;

  bool isActive;

  /// Returns a shallow copy of this [AgentKey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentKey copyWith({
    int? id,
    String? agentName,
    String? keyPrefix,
    DateTime? createdAt,
    DateTime? lastUsedAt = const _isc.$UndefinedDateTime(),
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentKey',
      if (id != null) 'id': id,
      'agentName': agentName,
      'keyPrefix': keyPrefix,
      'createdAt': createdAt.toJson(),
      if (lastUsedAt != null) 'lastUsedAt': lastUsedAt?.toJson(),
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentKey',
      if (id != null) 'id': id,
      'agentName': agentName,
      'keyPrefix': keyPrefix,
      'createdAt': createdAt.toJson(),
      if (lastUsedAt != null) 'lastUsedAt': lastUsedAt?.toJson(),
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AgentKeyImpl extends AgentKey {
  _AgentKeyImpl({
    int? id,
    required String agentName,
    required String keyPrefix,
    DateTime? createdAt,
    DateTime? lastUsedAt,
    bool? isActive,
  }) : super._(
         id: id,
         agentName: agentName,
         keyPrefix: keyPrefix,
         createdAt: createdAt,
         lastUsedAt: lastUsedAt,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [AgentKey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentKey copyWith({
    Object? id = _Undefined,
    String? agentName,
    String? keyPrefix,
    DateTime? createdAt,
    DateTime? lastUsedAt = const _isc.$UndefinedDateTime(),
    bool? isActive,
  }) {
    return AgentKey(
      id: id is int? ? id : this.id,
      agentName: agentName ?? this.agentName,
      keyPrefix: keyPrefix ?? this.keyPrefix,
      createdAt: createdAt ?? this.createdAt,
      lastUsedAt: lastUsedAt is _isc.UndefinedSentinel
          ? this.lastUsedAt
          : lastUsedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}
