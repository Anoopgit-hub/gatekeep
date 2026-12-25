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

/// Immediate response from triggering an action via the built-in Simulator.
abstract class SimulationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SimulationResult._({
    required this.requestId,
    required this.status,
    required this.humanSummary,
    required this.riskScore,
    this.matchedPolicyName,
    required this.message,
    this.expiresAt,
  });

  factory SimulationResult({
    required int requestId,
    required _istnepox.ActionStatus status,
    required String humanSummary,
    required int riskScore,
    String? matchedPolicyName,
    required String message,
    DateTime? expiresAt,
  }) = _SimulationResultImpl;

  factory SimulationResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return SimulationResult(
      requestId: jsonSerialization['requestId'] as int,
      status: _istnepox.ActionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      humanSummary: jsonSerialization['humanSummary'] as String,
      riskScore: jsonSerialization['riskScore'] as int,
      matchedPolicyName: jsonSerialization['matchedPolicyName'] as String?,
      message: jsonSerialization['message'] as String,
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
    );
  }

  int requestId;

  _istnepox.ActionStatus status;

  String humanSummary;

  int riskScore;

  String? matchedPolicyName;

  String message;

  DateTime? expiresAt;

  /// Returns a shallow copy of this [SimulationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SimulationResult copyWith({
    int? requestId,
    _istnepox.ActionStatus? status,
    String? humanSummary,
    int? riskScore,
    String? matchedPolicyName,
    String? message,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SimulationResult',
      'requestId': requestId,
      'status': status.toJson(),
      'humanSummary': humanSummary,
      'riskScore': riskScore,
      if (matchedPolicyName != null) 'matchedPolicyName': matchedPolicyName,
      'message': message,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SimulationResult',
      'requestId': requestId,
      'status': status.toJson(),
      'humanSummary': humanSummary,
      'riskScore': riskScore,
      if (matchedPolicyName != null) 'matchedPolicyName': matchedPolicyName,
      'message': message,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SimulationResultImpl extends SimulationResult {
  _SimulationResultImpl({
    required int requestId,
    required _istnepox.ActionStatus status,
    required String humanSummary,
    required int riskScore,
    String? matchedPolicyName,
    required String message,
    DateTime? expiresAt,
  }) : super._(
         requestId: requestId,
         status: status,
         humanSummary: humanSummary,
         riskScore: riskScore,
         matchedPolicyName: matchedPolicyName,
         message: message,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [SimulationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SimulationResult copyWith({
    int? requestId,
    _istnepox.ActionStatus? status,
    String? humanSummary,
    int? riskScore,
    Object? matchedPolicyName = _Undefined,
    String? message,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
  }) {
    return SimulationResult(
      requestId: requestId ?? this.requestId,
      status: status ?? this.status,
      humanSummary: humanSummary ?? this.humanSummary,
      riskScore: riskScore ?? this.riskScore,
      matchedPolicyName: matchedPolicyName is String?
          ? matchedPolicyName
          : this.matchedPolicyName,
      message: message ?? this.message,
      expiresAt: expiresAt is _isc.UndefinedSentinel
          ? this.expiresAt
          : expiresAt,
    );
  }
}
