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
import 'package:gatekeep_client/src/protocol/protocol.dart' as _ib7wm1kd;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'action_request.dart' as _ii1w3lxm;

/// Real-time event broadcast over Serverpod streams when an ActionRequest changes.
abstract class ActionEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionEvent._({
    required this.eventType,
    required this.request,
    required this.timestamp,
  });

  factory ActionEvent({
    required String eventType,
    required _ii1w3lxm.ActionRequest request,
    required DateTime timestamp,
  }) = _ActionEventImpl;

  factory ActionEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionEvent(
      eventType: jsonSerialization['eventType'] as String,
      request: _ib7wm1kd.Protocol().deserialize<_ii1w3lxm.ActionRequest>(
        jsonSerialization['request'],
      ),
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String eventType;

  _ii1w3lxm.ActionRequest request;

  DateTime timestamp;

  /// Returns a shallow copy of this [ActionEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionEvent copyWith({
    String? eventType,
    _ii1w3lxm.ActionRequest? request,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionEvent',
      'eventType': eventType,
      'request': request.toJson(),
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionEvent',
      'eventType': eventType,
      'request': request.toJsonForProtocol(),
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ActionEventImpl extends ActionEvent {
  _ActionEventImpl({
    required String eventType,
    required _ii1w3lxm.ActionRequest request,
    required DateTime timestamp,
  }) : super._(
         eventType: eventType,
         request: request,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [ActionEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionEvent copyWith({
    String? eventType,
    _ii1w3lxm.ActionRequest? request,
    DateTime? timestamp,
  }) {
    return ActionEvent(
      eventType: eventType ?? this.eventType,
      request: request ?? this.request.copyWith(),
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
