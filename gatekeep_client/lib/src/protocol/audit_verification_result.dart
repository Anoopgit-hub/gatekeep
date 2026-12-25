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

/// Result of verifying the SHA-256 hash chain across all audit entries.
abstract class AuditVerificationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditVerificationResult._({
    required this.valid,
    required this.totalEntries,
    this.brokenAtEntryId,
    this.brokenReason,
    this.latestHash,
    required this.verifiedAt,
  });

  factory AuditVerificationResult({
    required bool valid,
    required int totalEntries,
    int? brokenAtEntryId,
    String? brokenReason,
    String? latestHash,
    required DateTime verifiedAt,
  }) = _AuditVerificationResultImpl;

  factory AuditVerificationResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AuditVerificationResult(
      valid: _isc.BoolJsonExtension.fromJson(jsonSerialization['valid']),
      totalEntries: jsonSerialization['totalEntries'] as int,
      brokenAtEntryId: jsonSerialization['brokenAtEntryId'] as int?,
      brokenReason: jsonSerialization['brokenReason'] as String?,
      latestHash: jsonSerialization['latestHash'] as String?,
      verifiedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['verifiedAt'],
      ),
    );
  }

  bool valid;

  int totalEntries;

  int? brokenAtEntryId;

  String? brokenReason;

  String? latestHash;

  DateTime verifiedAt;

  /// Returns a shallow copy of this [AuditVerificationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditVerificationResult copyWith({
    bool? valid,
    int? totalEntries,
    int? brokenAtEntryId,
    String? brokenReason,
    String? latestHash,
    DateTime? verifiedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditVerificationResult',
      'valid': valid,
      'totalEntries': totalEntries,
      if (brokenAtEntryId != null) 'brokenAtEntryId': brokenAtEntryId,
      if (brokenReason != null) 'brokenReason': brokenReason,
      if (latestHash != null) 'latestHash': latestHash,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditVerificationResult',
      'valid': valid,
      'totalEntries': totalEntries,
      if (brokenAtEntryId != null) 'brokenAtEntryId': brokenAtEntryId,
      if (brokenReason != null) 'brokenReason': brokenReason,
      if (latestHash != null) 'latestHash': latestHash,
      'verifiedAt': verifiedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditVerificationResultImpl extends AuditVerificationResult {
  _AuditVerificationResultImpl({
    required bool valid,
    required int totalEntries,
    int? brokenAtEntryId,
    String? brokenReason,
    String? latestHash,
    required DateTime verifiedAt,
  }) : super._(
         valid: valid,
         totalEntries: totalEntries,
         brokenAtEntryId: brokenAtEntryId,
         brokenReason: brokenReason,
         latestHash: latestHash,
         verifiedAt: verifiedAt,
       );

  /// Returns a shallow copy of this [AuditVerificationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditVerificationResult copyWith({
    bool? valid,
    int? totalEntries,
    Object? brokenAtEntryId = _Undefined,
    Object? brokenReason = _Undefined,
    Object? latestHash = _Undefined,
    DateTime? verifiedAt,
  }) {
    return AuditVerificationResult(
      valid: valid ?? this.valid,
      totalEntries: totalEntries ?? this.totalEntries,
      brokenAtEntryId: brokenAtEntryId is int?
          ? brokenAtEntryId
          : this.brokenAtEntryId,
      brokenReason: brokenReason is String? ? brokenReason : this.brokenReason,
      latestHash: latestHash is String? ? latestHash : this.latestHash,
      verifiedAt: verifiedAt ?? this.verifiedAt,
    );
  }
}
