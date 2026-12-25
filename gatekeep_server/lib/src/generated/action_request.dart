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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'action_status.dart' as _istnepox;

/// An AI agent tool call intercepted by Gatekeep.
abstract class ActionRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
      decidedBy: jsonSerialization['decidedBy'] as String?,
      decisionReason: jsonSerialization['decisionReason'] as String?,
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
    );
  }

  static final t = ActionRequestTable();

  static const db = ActionRequestRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ActionRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? expiresAt = const _is.$UndefinedDateTime(),
    DateTime? decidedAt = const _is.$UndefinedDateTime(),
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

  static ActionRequestInclude include() {
    return ActionRequestInclude._();
  }

  static ActionRequestIncludeList includeList({
    _is.WhereExpressionBuilder<ActionRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRequestTable>? orderBy,
    _is.OrderByListBuilder<ActionRequestTable>? orderByList,
    ActionRequestInclude? include,
  }) {
    return ActionRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionRequest.t),
      orderByList: orderByList?.call(ActionRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? expiresAt = const _is.$UndefinedDateTime(),
    DateTime? decidedAt = const _is.$UndefinedDateTime(),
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
      expiresAt: expiresAt is _is.UndefinedSentinel
          ? this.expiresAt
          : expiresAt,
      decidedAt: decidedAt is _is.UndefinedSentinel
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

class ActionRequestUpdateTable extends _is.UpdateTable<ActionRequestTable> {
  ActionRequestUpdateTable(super.table);

  _is.ColumnValue<String, String> agentName(String value) => _is.ColumnValue(
    table.agentName,
    value,
  );

  _is.ColumnValue<String, String> toolName(String value) => _is.ColumnValue(
    table.toolName,
    value,
  );

  _is.ColumnValue<String, String> payloadJson(String value) => _is.ColumnValue(
    table.payloadJson,
    value,
  );

  _is.ColumnValue<String, String> humanSummary(String value) => _is.ColumnValue(
    table.humanSummary,
    value,
  );

  _is.ColumnValue<String, String> matchedPolicyName(String? value) =>
      _is.ColumnValue(
        table.matchedPolicyName,
        value,
      );

  _is.ColumnValue<int, int> riskScore(int value) => _is.ColumnValue(
    table.riskScore,
    value,
  );

  _is.ColumnValue<_istnepox.ActionStatus, _istnepox.ActionStatus> status(
    _istnepox.ActionStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime? value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> decidedAt(DateTime? value) =>
      _is.ColumnValue(
        table.decidedAt,
        value,
      );

  _is.ColumnValue<String, String> decidedBy(String? value) => _is.ColumnValue(
    table.decidedBy,
    value,
  );

  _is.ColumnValue<String, String> decisionReason(String? value) =>
      _is.ColumnValue(
        table.decisionReason,
        value,
      );

  _is.ColumnValue<bool, bool> isSimulated(bool value) => _is.ColumnValue(
    table.isSimulated,
    value,
  );
}

class ActionRequestTable extends _is.Table<int?> {
  ActionRequestTable({super.tableRelation})
    : super(tableName: 'action_request') {
    updateTable = ActionRequestUpdateTable(this);
    agentName = _is.ColumnString(
      'agentName',
      this,
    );
    toolName = _is.ColumnString(
      'toolName',
      this,
    );
    payloadJson = _is.ColumnString(
      'payloadJson',
      this,
    );
    humanSummary = _is.ColumnString(
      'humanSummary',
      this,
    );
    matchedPolicyName = _is.ColumnString(
      'matchedPolicyName',
      this,
    );
    riskScore = _is.ColumnInt(
      'riskScore',
      this,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    decidedAt = _is.ColumnDateTime(
      'decidedAt',
      this,
    );
    decidedBy = _is.ColumnString(
      'decidedBy',
      this,
    );
    decisionReason = _is.ColumnString(
      'decisionReason',
      this,
    );
    isSimulated = _is.ColumnBool(
      'isSimulated',
      this,
      hasDefault: true,
    );
  }

  late final ActionRequestUpdateTable updateTable;

  late final _is.ColumnString agentName;

  late final _is.ColumnString toolName;

  late final _is.ColumnString payloadJson;

  late final _is.ColumnString humanSummary;

  late final _is.ColumnString matchedPolicyName;

  late final _is.ColumnInt riskScore;

  late final _is.ColumnEnum<_istnepox.ActionStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime decidedAt;

  late final _is.ColumnString decidedBy;

  late final _is.ColumnString decisionReason;

  late final _is.ColumnBool isSimulated;

  @override
  List<_is.Column> get columns => [
    id,
    agentName,
    toolName,
    payloadJson,
    humanSummary,
    matchedPolicyName,
    riskScore,
    status,
    createdAt,
    expiresAt,
    decidedAt,
    decidedBy,
    decisionReason,
    isSimulated,
  ];
}

class ActionRequestInclude extends _is.IncludeObject {
  ActionRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ActionRequest.t;
}

class ActionRequestIncludeList extends _is.IncludeList {
  ActionRequestIncludeList._({
    _is.WhereExpressionBuilder<ActionRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ActionRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ActionRequest.t;
}

class ActionRequestRepository {
  const ActionRequestRepository._();

  /// Returns a list of [ActionRequest]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ActionRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRequestTable>? orderBy,
    _is.OrderByListBuilder<ActionRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ActionRequest>(
      where: where?.call(ActionRequest.t),
      orderBy: orderBy?.call(ActionRequest.t),
      orderByList: orderByList?.call(ActionRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ActionRequest]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ActionRequest.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ActionRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRequestTable>? orderBy,
    _is.OrderByListBuilder<ActionRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ActionRequest>(
      where: where?.call(ActionRequest.t),
      orderBy: orderBy?.call(ActionRequest.t),
      orderByList: orderByList?.call(ActionRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ActionRequest] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ActionRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<ActionRequestTable>? orderBy,
    _is.OrderByListBuilder<ActionRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ActionRequest>(
      where: where?.call(ActionRequest.t),
      orderBy: orderBy?.call(ActionRequest.t),
      orderByList: orderByList?.call(ActionRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ActionRequest] by its [id] or null if no such row exists.
  Future<ActionRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ActionRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ActionRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [ActionRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRequest>> insert(
    _is.DatabaseSession session,
    List<ActionRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ActionRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ActionRequest] and returns the inserted row.
  ///
  /// The returned [ActionRequest] will have its `id` field set.
  Future<ActionRequest> insertRow(
    _is.DatabaseSession session,
    ActionRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ActionRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ActionRequest]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ActionRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRequest>> upsert(
    _is.DatabaseSession session,
    List<ActionRequest> rows, {
    required _is.ColumnSelections<ActionRequestTable> conflictColumns,
    _is.ColumnSelections<ActionRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ActionRequest>(
      rows,
      conflictColumns: conflictColumns(ActionRequest.t),
      updateColumns: updateColumns?.call(ActionRequest.t),
      updateWhere: updateWhere?.call(ActionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ActionRequest] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ActionRequest] will have its `id` field set.
  Future<ActionRequest?> upsertRow(
    _is.DatabaseSession session,
    ActionRequest row, {
    required _is.ColumnSelections<ActionRequestTable> conflictColumns,
    _is.ColumnSelections<ActionRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<ActionRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ActionRequest>(
      row,
      conflictColumns: conflictColumns(ActionRequest.t),
      updateColumns: updateColumns?.call(ActionRequest.t),
      updateWhere: updateWhere?.call(ActionRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [ActionRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRequest>> update(
    _is.DatabaseSession session,
    List<ActionRequest> rows, {
    _is.ColumnSelections<ActionRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ActionRequest>(
      rows,
      columns: columns?.call(ActionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ActionRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ActionRequest> updateRow(
    _is.DatabaseSession session,
    ActionRequest row, {
    _is.ColumnSelections<ActionRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ActionRequest>(
      row,
      columns: columns?.call(ActionRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ActionRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ActionRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ActionRequestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ActionRequest>(
      id,
      columnValues: columnValues(ActionRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ActionRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ActionRequestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ActionRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ActionRequestTable>? orderBy,
    _is.OrderByListBuilder<ActionRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ActionRequest>(
      columnValues: columnValues(ActionRequest.t.updateTable),
      where: where(ActionRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ActionRequest.t),
      orderByList: orderByList?.call(ActionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ActionRequest]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRequest>> delete(
    _is.DatabaseSession session,
    List<ActionRequest> rows, {
    _is.OrderByBuilder<ActionRequestTable>? orderBy,
    _is.OrderByListBuilder<ActionRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ActionRequest>(
      rows,
      orderBy: orderBy?.call(ActionRequest.t),
      orderByList: orderByList?.call(ActionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ActionRequest].
  Future<ActionRequest> deleteRow(
    _is.DatabaseSession session,
    ActionRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ActionRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ActionRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionRequestTable> where,
    _is.OrderByBuilder<ActionRequestTable>? orderBy,
    _is.OrderByListBuilder<ActionRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ActionRequest>(
      where: where(ActionRequest.t),
      orderBy: orderBy?.call(ActionRequest.t),
      orderByList: orderByList?.call(ActionRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ActionRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ActionRequest>(
      where: where?.call(ActionRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ActionRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ActionRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ActionRequest>(
      where: where(ActionRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
