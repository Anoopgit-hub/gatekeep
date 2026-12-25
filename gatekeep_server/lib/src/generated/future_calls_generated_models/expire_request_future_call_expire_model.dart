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

abstract class ExpireRequestFutureCallExpireModel
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ExpireRequestFutureCallExpireModel._({required this.requestId});

  factory ExpireRequestFutureCallExpireModel({required int requestId}) =
      _ExpireRequestFutureCallExpireModelImpl;

  factory ExpireRequestFutureCallExpireModel.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExpireRequestFutureCallExpireModel(
      requestId: jsonSerialization['requestId'] as int,
    );
  }

  int requestId;

  /// Returns a shallow copy of this [ExpireRequestFutureCallExpireModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExpireRequestFutureCallExpireModel copyWith({int? requestId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpireRequestFutureCallExpireModel',
      'requestId': requestId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ExpireRequestFutureCallExpireModelImpl
    extends ExpireRequestFutureCallExpireModel {
  _ExpireRequestFutureCallExpireModelImpl({required int requestId})
    : super._(requestId: requestId);

  /// Returns a shallow copy of this [ExpireRequestFutureCallExpireModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExpireRequestFutureCallExpireModel copyWith({int? requestId}) {
    return ExpireRequestFutureCallExpireModel(
      requestId: requestId ?? this.requestId,
    );
  }
}
