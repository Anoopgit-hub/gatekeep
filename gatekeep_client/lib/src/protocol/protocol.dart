/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:gatekeep_client/src/protocol/action_request.dart' as _ikyg7n5o;
import 'package:gatekeep_client/src/protocol/agent_key.dart' as _if7qb7s1;
import 'package:gatekeep_client/src/protocol/audit_entry.dart' as _i661lvft;
import 'package:gatekeep_client/src/protocol/policy.dart' as _ic3iectq;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'action_event.dart' as _i84w9bp6;
import 'action_request.dart' as _ii1w3lxm;
import 'action_status.dart' as _istnepox;
import 'agent_key.dart' as _icmk2zb4;
import 'audit_entry.dart' as _i1613bfs;
import 'audit_verification_result.dart' as _i6kk9w21;
import 'created_agent_key.dart' as _i4yh5hw5;
import 'dashboard_stats.dart' as _iao0krc3;
import 'gatekeep_exception.dart' as _i49kk9rc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'policy.dart' as _if7d246m;
import 'policy_decision.dart' as _i43d2x1v;
import 'simulation_result.dart' as _i88fmcki;
export 'action_event.dart';
export 'action_request.dart';
export 'action_status.dart';
export 'agent_key.dart';
export 'audit_entry.dart';
export 'audit_verification_result.dart';
export 'created_agent_key.dart';
export 'dashboard_stats.dart';
export 'gatekeep_exception.dart';
export 'greetings/greeting.dart';
export 'policy.dart';
export 'policy_decision.dart';
export 'simulation_result.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i84w9bp6.ActionEvent>,
          _isc.getType<_ii1w3lxm.ActionRequest>,
          _isc.getType<_istnepox.ActionStatus>,
          _isc.getType<_icmk2zb4.AgentKey>,
          _isc.getType<_i1613bfs.AuditEntry>,
          _isc.getType<_i6kk9w21.AuditVerificationResult>,
          _isc.getType<_i4yh5hw5.CreatedAgentKey>,
          _isc.getType<_iao0krc3.DashboardStats>,
          _isc.getType<_i49kk9rc.GatekeepException>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_if7d246m.Policy>,
          _isc.getType<_i43d2x1v.PolicyDecision>,
          _isc.getType<_i88fmcki.SimulationResult>,
          _isc.getType<_i84w9bp6.ActionEvent?>,
          _isc.getType<_ii1w3lxm.ActionRequest?>,
          _isc.getType<_istnepox.ActionStatus?>,
          _isc.getType<_icmk2zb4.AgentKey?>,
          _isc.getType<_i1613bfs.AuditEntry?>,
          _isc.getType<_i6kk9w21.AuditVerificationResult?>,
          _isc.getType<_i4yh5hw5.CreatedAgentKey?>,
          _isc.getType<_iao0krc3.DashboardStats?>,
          _isc.getType<_i49kk9rc.GatekeepException?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_if7d246m.Policy?>,
          _isc.getType<_i43d2x1v.PolicyDecision?>,
          _isc.getType<_i88fmcki.SimulationResult?>,
          _isc.getType<List<_ikyg7n5o.ActionRequest>>,
          _isc.getType<List<_i661lvft.AuditEntry>>,
          _isc.getType<List<_ic3iectq.Policy>>,
          _isc.getType<List<_if7qb7s1.AgentKey>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ActionEvent',
          'ActionRequest',
          'ActionStatus',
          'AgentKey',
          'AuditEntry',
          'AuditVerificationResult',
          'CreatedAgentKey',
          'DashboardStats',
          'GatekeepException',
          'Greeting',
          'Policy',
          'PolicyDecision',
          'SimulationResult',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i84w9bp6.ActionEvent) {
      return _i84w9bp6.ActionEvent.fromJson(data) as T;
    }
    if (t == _ii1w3lxm.ActionRequest) {
      return _ii1w3lxm.ActionRequest.fromJson(data) as T;
    }
    if (t == _istnepox.ActionStatus) {
      return _istnepox.ActionStatus.fromJson(data) as T;
    }
    if (t == _icmk2zb4.AgentKey) {
      return _icmk2zb4.AgentKey.fromJson(data) as T;
    }
    if (t == _i1613bfs.AuditEntry) {
      return _i1613bfs.AuditEntry.fromJson(data) as T;
    }
    if (t == _i6kk9w21.AuditVerificationResult) {
      return _i6kk9w21.AuditVerificationResult.fromJson(data) as T;
    }
    if (t == _i4yh5hw5.CreatedAgentKey) {
      return _i4yh5hw5.CreatedAgentKey.fromJson(data) as T;
    }
    if (t == _iao0krc3.DashboardStats) {
      return _iao0krc3.DashboardStats.fromJson(data) as T;
    }
    if (t == _i49kk9rc.GatekeepException) {
      return _i49kk9rc.GatekeepException.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _if7d246m.Policy) {
      return _if7d246m.Policy.fromJson(data) as T;
    }
    if (t == _i43d2x1v.PolicyDecision) {
      return _i43d2x1v.PolicyDecision.fromJson(data) as T;
    }
    if (t == _i88fmcki.SimulationResult) {
      return _i88fmcki.SimulationResult.fromJson(data) as T;
    }
    if (t == _isc.getType<_i84w9bp6.ActionEvent?>()) {
      return (data != null ? _i84w9bp6.ActionEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii1w3lxm.ActionRequest?>()) {
      return (data != null ? _ii1w3lxm.ActionRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_istnepox.ActionStatus?>()) {
      return (data != null ? _istnepox.ActionStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icmk2zb4.AgentKey?>()) {
      return (data != null ? _icmk2zb4.AgentKey.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1613bfs.AuditEntry?>()) {
      return (data != null ? _i1613bfs.AuditEntry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6kk9w21.AuditVerificationResult?>()) {
      return (data != null
              ? _i6kk9w21.AuditVerificationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4yh5hw5.CreatedAgentKey?>()) {
      return (data != null ? _i4yh5hw5.CreatedAgentKey.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iao0krc3.DashboardStats?>()) {
      return (data != null ? _iao0krc3.DashboardStats.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i49kk9rc.GatekeepException?>()) {
      return (data != null ? _i49kk9rc.GatekeepException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_if7d246m.Policy?>()) {
      return (data != null ? _if7d246m.Policy.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i43d2x1v.PolicyDecision?>()) {
      return (data != null ? _i43d2x1v.PolicyDecision.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i88fmcki.SimulationResult?>()) {
      return (data != null ? _i88fmcki.SimulationResult.fromJson(data) : null)
          as T;
    }
    if (t == List<_ikyg7n5o.ActionRequest>) {
      return (data as List)
              .map((e) => deserialize<_ikyg7n5o.ActionRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_i661lvft.AuditEntry>) {
      return (data as List)
              .map((e) => deserialize<_i661lvft.AuditEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_ic3iectq.Policy>) {
      return (data as List)
              .map((e) => deserialize<_ic3iectq.Policy>(e))
              .toList()
          as T;
    }
    if (t == List<_if7qb7s1.AgentKey>) {
      return (data as List)
              .map((e) => deserialize<_if7qb7s1.AgentKey>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i84w9bp6.ActionEvent => 'ActionEvent',
      _ii1w3lxm.ActionRequest => 'ActionRequest',
      _istnepox.ActionStatus => 'ActionStatus',
      _icmk2zb4.AgentKey => 'AgentKey',
      _i1613bfs.AuditEntry => 'AuditEntry',
      _i6kk9w21.AuditVerificationResult => 'AuditVerificationResult',
      _i4yh5hw5.CreatedAgentKey => 'CreatedAgentKey',
      _iao0krc3.DashboardStats => 'DashboardStats',
      _i49kk9rc.GatekeepException => 'GatekeepException',
      _izw8z7ou.Greeting => 'Greeting',
      _if7d246m.Policy => 'Policy',
      _i43d2x1v.PolicyDecision => 'PolicyDecision',
      _i88fmcki.SimulationResult => 'SimulationResult',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('gatekeep.', '');
    }

    switch (data) {
      case _i84w9bp6.ActionEvent():
        return 'ActionEvent';
      case _ii1w3lxm.ActionRequest():
        return 'ActionRequest';
      case _istnepox.ActionStatus():
        return 'ActionStatus';
      case _icmk2zb4.AgentKey():
        return 'AgentKey';
      case _i1613bfs.AuditEntry():
        return 'AuditEntry';
      case _i6kk9w21.AuditVerificationResult():
        return 'AuditVerificationResult';
      case _i4yh5hw5.CreatedAgentKey():
        return 'CreatedAgentKey';
      case _iao0krc3.DashboardStats():
        return 'DashboardStats';
      case _i49kk9rc.GatekeepException():
        return 'GatekeepException';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _if7d246m.Policy():
        return 'Policy';
      case _i43d2x1v.PolicyDecision():
        return 'PolicyDecision';
      case _i88fmcki.SimulationResult():
        return 'SimulationResult';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActionEvent') {
      return deserialize<_i84w9bp6.ActionEvent>(data['data']);
    }
    if (dataClassName == 'ActionRequest') {
      return deserialize<_ii1w3lxm.ActionRequest>(data['data']);
    }
    if (dataClassName == 'ActionStatus') {
      return deserialize<_istnepox.ActionStatus>(data['data']);
    }
    if (dataClassName == 'AgentKey') {
      return deserialize<_icmk2zb4.AgentKey>(data['data']);
    }
    if (dataClassName == 'AuditEntry') {
      return deserialize<_i1613bfs.AuditEntry>(data['data']);
    }
    if (dataClassName == 'AuditVerificationResult') {
      return deserialize<_i6kk9w21.AuditVerificationResult>(data['data']);
    }
    if (dataClassName == 'CreatedAgentKey') {
      return deserialize<_i4yh5hw5.CreatedAgentKey>(data['data']);
    }
    if (dataClassName == 'DashboardStats') {
      return deserialize<_iao0krc3.DashboardStats>(data['data']);
    }
    if (dataClassName == 'GatekeepException') {
      return deserialize<_i49kk9rc.GatekeepException>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Policy') {
      return deserialize<_if7d246m.Policy>(data['data']);
    }
    if (dataClassName == 'PolicyDecision') {
      return deserialize<_i43d2x1v.PolicyDecision>(data['data']);
    }
    if (dataClassName == 'SimulationResult') {
      return deserialize<_i88fmcki.SimulationResult>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('gatekeep', this);
    _iacc.Protocol().registerHostProtocol('gatekeep', this);
  }

  @override
  String getModuleName() => 'gatekeep';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
