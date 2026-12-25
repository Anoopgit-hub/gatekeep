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
import 'package:serverpod/serverpod.dart' as _is;

/// Returned once when a new AgentKey is created so the raw key can be copied.
abstract class CreatedAgentKey
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CreatedAgentKey._({
    required this.id,
    required this.agentName,
    required this.keyPrefix,
    required this.rawKey,
    required this.createdAt,
  });

  factory CreatedAgentKey({
    required int id,
    required String agentName,
    required String keyPrefix,
    required String rawKey,
    required DateTime createdAt,
  }) = _CreatedAgentKeyImpl;

  factory CreatedAgentKey.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreatedAgentKey(
      id: jsonSerialization['id'] as int,
      agentName: jsonSerialization['agentName'] as String,
      keyPrefix: jsonSerialization['keyPrefix'] as String,
      rawKey: jsonSerialization['rawKey'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  String agentName;

  String keyPrefix;

  String rawKey;

  DateTime createdAt;

  /// Returns a shallow copy of this [CreatedAgentKey]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CreatedAgentKey copyWith({
    int? id,
    String? agentName,
    String? keyPrefix,
    String? rawKey,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreatedAgentKey',
      'id': id,
      'agentName': agentName,
      'keyPrefix': keyPrefix,
      'rawKey': rawKey,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreatedAgentKey',
      'id': id,
      'agentName': agentName,
      'keyPrefix': keyPrefix,
      'rawKey': rawKey,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CreatedAgentKeyImpl extends CreatedAgentKey {
  _CreatedAgentKeyImpl({
    required int id,
    required String agentName,
    required String keyPrefix,
    required String rawKey,
    required DateTime createdAt,
  }) : super._(
         id: id,
         agentName: agentName,
         keyPrefix: keyPrefix,
         rawKey: rawKey,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CreatedAgentKey]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CreatedAgentKey copyWith({
    int? id,
    String? agentName,
    String? keyPrefix,
    String? rawKey,
    DateTime? createdAt,
  }) {
    return CreatedAgentKey(
      id: id ?? this.id,
      agentName: agentName ?? this.agentName,
      keyPrefix: keyPrefix ?? this.keyPrefix,
      rawKey: rawKey ?? this.rawKey,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
