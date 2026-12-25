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
import 'action_status.dart' as _istnepox;

/// An AI agent tool call intercepted by Gatekeep.
abstract class ActionRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionRequest._({
    this.id,
    required this.agentName,
    required this.toolName,
    required this.payloadJson,
    required this.humanSummary,
    this.matchedPolicyName,
    int? riskScore,
    required this.status,
    DateTime? createdAt,
    this.expiresAt,
    this.decidedAt,
    this.decidedBy,
    this.decisionReason,
    bool? isSimulated,
  }) : riskScore = riskScore ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       isSimulated = isSimulated ?? false;

  factory ActionRequest({
    int? id,
    required String agentName,
    required String toolName,
    required String payloadJson,
    required String humanSummary,
    String? matchedPolicyName,
    int? riskScore,
    required _istnepox.ActionStatus status,
    DateTime? createdAt,
    DateTime? expiresAt,
    DateTime? decidedAt,
    String? decidedBy,
    String? decisionReason,
    bool? isSimulated,
  }) = _ActionRequestImpl;

  factory ActionRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionRequest(
      id: jsonSerialization['id'] as int?,
      agentName: jsonSerialization['agentName'] as String,
      toolName: jsonSerialization['toolName'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      humanSummary: jsonSerialization['humanSummary'] as String,
      matchedPolicyName: jsonSerialization['matchedPolicyName'] as String?,
      riskScore: jsonSerialization['riskScore'] as int?,
      status: _istnepox.ActionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
      decidedBy: jsonSerialization['decidedBy'] as String?,
      decisionReason: jsonSerialization['decisionReason'] as String?,
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String agentName;

  String toolName;

  String payloadJson;

  String humanSummary;

  String? matchedPolicyName;

  int riskScore;

  _istnepox.ActionStatus status;

  DateTime createdAt;

  DateTime? expiresAt;

  DateTime? decidedAt;

  String? decidedBy;

  String? decisionReason;

  bool isSimulated;

  /// Returns a shallow copy of this [ActionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionRequest copyWith({
    int? id,
    String? agentName,
    String? toolName,
    String? payloadJson,
    String? humanSummary,
    String? matchedPolicyName,
    int? riskScore,
    _istnepox.ActionStatus? status,
    DateTime? createdAt,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
    String? decidedBy,
    String? decisionReason,
    bool? isSimulated,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionRequest',
      if (id != null) 'id': id,
      'agentName': agentName,
      'toolName': toolName,
      'payloadJson': payloadJson,
      'humanSummary': humanSummary,
      if (matchedPolicyName != null) 'matchedPolicyName': matchedPolicyName,
      'riskScore': riskScore,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
      if (decidedBy != null) 'decidedBy': decidedBy,
      if (decisionReason != null) 'decisionReason': decisionReason,
      'isSimulated': isSimulated,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionRequest',
      if (id != null) 'id': id,
      'agentName': agentName,
      'toolName': toolName,
      'payloadJson': payloadJson,
      'humanSummary': humanSummary,
      if (matchedPolicyName != null) 'matchedPolicyName': matchedPolicyName,
      'riskScore': riskScore,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
      if (decidedBy != null) 'decidedBy': decidedBy,
      if (decisionReason != null) 'decisionReason': decisionReason,
      'isSimulated': isSimulated,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionRequestImpl extends ActionRequest {
  _ActionRequestImpl({
    int? id,
    required String agentName,
    required String toolName,
    required String payloadJson,
    required String humanSummary,
    String? matchedPolicyName,
    int? riskScore,
    required _istnepox.ActionStatus status,
    DateTime? createdAt,
    DateTime? expiresAt,
    DateTime? decidedAt,
    String? decidedBy,
    String? decisionReason,
    bool? isSimulated,
  }) : super._(
         id: id,
         agentName: agentName,
         toolName: toolName,
         payloadJson: payloadJson,
         humanSummary: humanSummary,
         matchedPolicyName: matchedPolicyName,
         riskScore: riskScore,
         status: status,
         createdAt: createdAt,
         expiresAt: expiresAt,
         decidedAt: decidedAt,
         decidedBy: decidedBy,
         decisionReason: decisionReason,
         isSimulated: isSimulated,
       );

  /// Returns a shallow copy of this [ActionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionRequest copyWith({
    Object? id = _Undefined,
    String? agentName,
    String? toolName,
    String? payloadJson,
    String? humanSummary,
    Object? matchedPolicyName = _Undefined,
    int? riskScore,
    _istnepox.ActionStatus? status,
    DateTime? createdAt,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
    Object? decidedBy = _Undefined,
    Object? decisionReason = _Undefined,
    bool? isSimulated,
  }) {
    return ActionRequest(
      id: id is int? ? id : this.id,
      agentName: agentName ?? this.agentName,
      toolName: toolName ?? this.toolName,
      payloadJson: payloadJson ?? this.payloadJson,
      humanSummary: humanSummary ?? this.humanSummary,
      matchedPolicyName: matchedPolicyName is String?
          ? matchedPolicyName
          : this.matchedPolicyName,
      riskScore: riskScore ?? this.riskScore,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt is _isc.UndefinedSentinel
          ? this.expiresAt
          : expiresAt,
      decidedAt: decidedAt is _isc.UndefinedSentinel
          ? this.decidedAt
          : decidedAt,
      decidedBy: decidedBy is String? ? decidedBy : this.decidedBy,
      decisionReason: decisionReason is String?
          ? decisionReason
          : this.decisionReason,
      isSimulated: isSimulated ?? this.isSimulated,
    );
  }
}
