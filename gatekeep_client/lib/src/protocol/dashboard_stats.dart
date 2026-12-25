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

/// Aggregated counts shown in the Gatekeep dashboard header.
abstract class DashboardStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardStats._({
    required this.pending,
    required this.approved,
    required this.denied,
    required this.expired,
    required this.autoAllowed,
    required this.autoBlocked,
    required this.total,
  });

  factory DashboardStats({
    required int pending,
    required int approved,
    required int denied,
    required int expired,
    required int autoAllowed,
    required int autoBlocked,
    required int total,
  }) = _DashboardStatsImpl;

  factory DashboardStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardStats(
      pending: jsonSerialization['pending'] as int,
      approved: jsonSerialization['approved'] as int,
      denied: jsonSerialization['denied'] as int,
      expired: jsonSerialization['expired'] as int,
      autoAllowed: jsonSerialization['autoAllowed'] as int,
      autoBlocked: jsonSerialization['autoBlocked'] as int,
      total: jsonSerialization['total'] as int,
    );
  }

  int pending;

  int approved;

  int denied;

  int expired;

  int autoAllowed;

  int autoBlocked;

  int total;

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardStats copyWith({
    int? pending,
    int? approved,
    int? denied,
    int? expired,
    int? autoAllowed,
    int? autoBlocked,
    int? total,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardStats',
      'pending': pending,
      'approved': approved,
      'denied': denied,
      'expired': expired,
      'autoAllowed': autoAllowed,
      'autoBlocked': autoBlocked,
      'total': total,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardStats',
      'pending': pending,
      'approved': approved,
      'denied': denied,
      'expired': expired,
      'autoAllowed': autoAllowed,
      'autoBlocked': autoBlocked,
      'total': total,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardStatsImpl extends DashboardStats {
  _DashboardStatsImpl({
    required int pending,
    required int approved,
    required int denied,
    required int expired,
    required int autoAllowed,
    required int autoBlocked,
    required int total,
  }) : super._(
         pending: pending,
         approved: approved,
         denied: denied,
         expired: expired,
         autoAllowed: autoAllowed,
         autoBlocked: autoBlocked,
         total: total,
       );

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardStats copyWith({
    int? pending,
    int? approved,
    int? denied,
    int? expired,
    int? autoAllowed,
    int? autoBlocked,
    int? total,
  }) {
    return DashboardStats(
      pending: pending ?? this.pending,
      approved: approved ?? this.approved,
      denied: denied ?? this.denied,
      expired: expired ?? this.expired,
      autoAllowed: autoAllowed ?? this.autoAllowed,
      autoBlocked: autoBlocked ?? this.autoBlocked,
      total: total ?? this.total,
    );
  }
}
