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
import 'package:gatekeep_server/src/generated/action_request.dart' as _i5d56uzn;
import 'package:gatekeep_server/src/generated/agent_key.dart' as _iiyfasq9;
import 'package:gatekeep_server/src/generated/audit_entry.dart' as _iszk1e7o;
import 'package:gatekeep_server/src/generated/policy.dart' as _izdc7t9j;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'action_event.dart' as _i84w9bp6;
import 'action_request.dart' as _ii1w3lxm;
import 'action_status.dart' as _istnepox;
import 'agent_key.dart' as _icmk2zb4;
import 'audit_entry.dart' as _i1613bfs;
import 'audit_verification_result.dart' as _i6kk9w21;
import 'created_agent_key.dart' as _i4yh5hw5;
import 'dashboard_stats.dart' as _iao0krc3;
import 'future_calls_generated_models/expire_request_future_call_expire_model.dart'
    as _izfpt3tk;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i84w9bp6.ActionEvent>,
          _is.getType<_ii1w3lxm.ActionRequest>,
          _is.getType<_istnepox.ActionStatus>,
          _is.getType<_icmk2zb4.AgentKey>,
          _is.getType<_i1613bfs.AuditEntry>,
          _is.getType<_i6kk9w21.AuditVerificationResult>,
          _is.getType<_i4yh5hw5.CreatedAgentKey>,
          _is.getType<_iao0krc3.DashboardStats>,
          _is.getType<_izfpt3tk.ExpireRequestFutureCallExpireModel>,
          _is.getType<_i49kk9rc.GatekeepException>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_if7d246m.Policy>,
          _is.getType<_i43d2x1v.PolicyDecision>,
          _is.getType<_i88fmcki.SimulationResult>,
          _is.getType<_i84w9bp6.ActionEvent?>,
          _is.getType<_ii1w3lxm.ActionRequest?>,
          _is.getType<_istnepox.ActionStatus?>,
          _is.getType<_icmk2zb4.AgentKey?>,
          _is.getType<_i1613bfs.AuditEntry?>,
          _is.getType<_i6kk9w21.AuditVerificationResult?>,
          _is.getType<_i4yh5hw5.CreatedAgentKey?>,
          _is.getType<_iao0krc3.DashboardStats?>,
          _is.getType<_izfpt3tk.ExpireRequestFutureCallExpireModel?>,
          _is.getType<_i49kk9rc.GatekeepException?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_if7d246m.Policy?>,
          _is.getType<_i43d2x1v.PolicyDecision?>,
          _is.getType<_i88fmcki.SimulationResult?>,
          _is.getType<List<_i5d56uzn.ActionRequest>>,
          _is.getType<List<_iszk1e7o.AuditEntry>>,
          _is.getType<List<_izdc7t9j.Policy>>,
          _is.getType<List<_iiyfasq9.AgentKey>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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
          'ExpireRequestFutureCallExpireModel',
          'GatekeepException',
          'Greeting',
          'Policy',
          'PolicyDecision',
          'SimulationResult',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'action_request',
      dartName: 'ActionRequest',
      schema: 'public',
      module: 'gatekeep',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'agentName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toolName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payloadJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'humanSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'matchedPolicyName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'riskScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ActionStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'decidedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'decidedBy',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'decisionReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isSimulated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'action_request_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'action_request_agent_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'agentName',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'action_request_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'agent_key',
      dartName: 'AgentKey',
      schema: 'public',
      module: 'gatekeep',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'agentName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'keyPrefix',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'keyHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'lastUsedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'agent_key_hash_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'keyHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'agent_key_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'agentName',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'audit_entry',
      dartName: 'AuditEntry',
      schema: 'public',
      module: 'gatekeep',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'eventType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'actor',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'detailJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'timestamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'previousHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entryHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'audit_entry_request_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'audit_entry_timestamp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'timestamp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'policy',
      dartName: 'Policy',
      schema: 'public',
      module: 'gatekeep',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'toolPattern',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'matchKeywords',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'amountThreshold',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'decision',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:PolicyDecision',
        ),
        _isp.ColumnDefinition(
          name: 'riskLevel',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '50',
        ),
        _isp.ColumnDefinition(
          name: 'timeoutSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '45',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'isEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'policy_priority_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'priority',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'policy_enabled_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isEnabled',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _izfpt3tk.ExpireRequestFutureCallExpireModel) {
      return _izfpt3tk.ExpireRequestFutureCallExpireModel.fromJson(data) as T;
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
    if (t == _is.getType<_i84w9bp6.ActionEvent?>()) {
      return (data != null ? _i84w9bp6.ActionEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii1w3lxm.ActionRequest?>()) {
      return (data != null ? _ii1w3lxm.ActionRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_istnepox.ActionStatus?>()) {
      return (data != null ? _istnepox.ActionStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icmk2zb4.AgentKey?>()) {
      return (data != null ? _icmk2zb4.AgentKey.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1613bfs.AuditEntry?>()) {
      return (data != null ? _i1613bfs.AuditEntry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6kk9w21.AuditVerificationResult?>()) {
      return (data != null
              ? _i6kk9w21.AuditVerificationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4yh5hw5.CreatedAgentKey?>()) {
      return (data != null ? _i4yh5hw5.CreatedAgentKey.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iao0krc3.DashboardStats?>()) {
      return (data != null ? _iao0krc3.DashboardStats.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izfpt3tk.ExpireRequestFutureCallExpireModel?>()) {
      return (data != null
              ? _izfpt3tk.ExpireRequestFutureCallExpireModel.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i49kk9rc.GatekeepException?>()) {
      return (data != null ? _i49kk9rc.GatekeepException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if7d246m.Policy?>()) {
      return (data != null ? _if7d246m.Policy.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i43d2x1v.PolicyDecision?>()) {
      return (data != null ? _i43d2x1v.PolicyDecision.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i88fmcki.SimulationResult?>()) {
      return (data != null ? _i88fmcki.SimulationResult.fromJson(data) : null)
          as T;
    }
    if (t == List<_i5d56uzn.ActionRequest>) {
      return (data as List)
              .map((e) => deserialize<_i5d56uzn.ActionRequest>(e))
              .toList()
          as T;
    }
    if (t == List<_iszk1e7o.AuditEntry>) {
      return (data as List)
              .map((e) => deserialize<_iszk1e7o.AuditEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_izdc7t9j.Policy>) {
      return (data as List)
              .map((e) => deserialize<_izdc7t9j.Policy>(e))
              .toList()
          as T;
    }
    if (t == List<_iiyfasq9.AgentKey>) {
      return (data as List)
              .map((e) => deserialize<_iiyfasq9.AgentKey>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _izfpt3tk.ExpireRequestFutureCallExpireModel =>
        'ExpireRequestFutureCallExpireModel',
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
      case _izfpt3tk.ExpireRequestFutureCallExpireModel():
        return 'ExpireRequestFutureCallExpireModel';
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'ExpireRequestFutureCallExpireModel') {
      return deserialize<_izfpt3tk.ExpireRequestFutureCallExpireModel>(
        data['data'],
      );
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('gatekeep', this);
    _iacs.Protocol().registerHostProtocol('gatekeep', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ii1w3lxm.ActionRequest:
        return _ii1w3lxm.ActionRequest.t;
      case _icmk2zb4.AgentKey:
        return _icmk2zb4.AgentKey.t;
      case _i1613bfs.AuditEntry:
        return _i1613bfs.AuditEntry.t;
      case _if7d246m.Policy:
        return _if7d246m.Policy.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
