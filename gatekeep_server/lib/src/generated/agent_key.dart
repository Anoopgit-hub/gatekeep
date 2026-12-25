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

/// Registered AI agent API key. Raw keys are never stored — only SHA-256 hashes.
abstract class AgentKey
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AgentKey._({
    this.id,
    required this.agentName,
    required this.keyPrefix,
    this.keyHash,
    DateTime? createdAt,
    this.lastUsedAt,
    bool? isActive,
  }) : createdAt = createdAt ?? DateTime.now(),
       isActive = isActive ?? true;

  factory AgentKey({
    int? id,
    required String agentName,
    required String keyPrefix,
    String? keyHash,
    DateTime? createdAt,
    DateTime? lastUsedAt,
    bool? isActive,
  }) = _AgentKeyImpl;

  factory AgentKey.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentKey(
      id: jsonSerialization['id'] as int?,
      agentName: jsonSerialization['agentName'] as String,
      keyPrefix: jsonSerialization['keyPrefix'] as String,
      keyHash: jsonSerialization['keyHash'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastUsedAt: jsonSerialization['lastUsedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastUsedAt']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  static final t = AgentKeyTable();

  static const db = AgentKeyRepository._();

  @override
  int? id;

  String agentName;

  String keyPrefix;

  String? keyHash;

  DateTime createdAt;

  DateTime? lastUsedAt;

  bool isActive;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AgentKey]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AgentKey copyWith({
    int? id,
    String? agentName,
    String? keyPrefix,
    String? keyHash,
    DateTime? createdAt,
    DateTime? lastUsedAt = const _is.$UndefinedDateTime(),
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentKey',
      if (id != null) 'id': id,
      'agentName': agentName,
      'keyPrefix': keyPrefix,
      if (keyHash != null) 'keyHash': keyHash,
      'createdAt': createdAt.toJson(),
      if (lastUsedAt != null) 'lastUsedAt': lastUsedAt?.toJson(),
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentKey',
      if (id != null) 'id': id,
      'agentName': agentName,
      'keyPrefix': keyPrefix,
      'createdAt': createdAt.toJson(),
      if (lastUsedAt != null) 'lastUsedAt': lastUsedAt?.toJson(),
      'isActive': isActive,
    };
  }

  static AgentKeyInclude include() {
    return AgentKeyInclude._();
  }

  static AgentKeyIncludeList includeList({
    _is.WhereExpressionBuilder<AgentKeyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentKeyTable>? orderBy,
    _is.OrderByListBuilder<AgentKeyTable>? orderByList,
    AgentKeyInclude? include,
  }) {
    return AgentKeyIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AgentKey.t),
      orderByList: orderByList?.call(AgentKey.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AgentKeyImpl extends AgentKey {
  _AgentKeyImpl({
    int? id,
    required String agentName,
    required String keyPrefix,
    String? keyHash,
    DateTime? createdAt,
    DateTime? lastUsedAt,
    bool? isActive,
  }) : super._(
         id: id,
         agentName: agentName,
         keyPrefix: keyPrefix,
         keyHash: keyHash,
         createdAt: createdAt,
         lastUsedAt: lastUsedAt,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [AgentKey]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AgentKey copyWith({
    Object? id = _Undefined,
    String? agentName,
    String? keyPrefix,
    Object? keyHash = _Undefined,
    DateTime? createdAt,
    DateTime? lastUsedAt = const _is.$UndefinedDateTime(),
    bool? isActive,
  }) {
    return AgentKey(
      id: id is int? ? id : this.id,
      agentName: agentName ?? this.agentName,
      keyPrefix: keyPrefix ?? this.keyPrefix,
      keyHash: keyHash is String? ? keyHash : this.keyHash,
      createdAt: createdAt ?? this.createdAt,
      lastUsedAt: lastUsedAt is _is.UndefinedSentinel
          ? this.lastUsedAt
          : lastUsedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

class AgentKeyUpdateTable extends _is.UpdateTable<AgentKeyTable> {
  AgentKeyUpdateTable(super.table);

  _is.ColumnValue<String, String> agentName(String value) => _is.ColumnValue(
    table.agentName,
    value,
  );

  _is.ColumnValue<String, String> keyPrefix(String value) => _is.ColumnValue(
    table.keyPrefix,
    value,
  );

  _is.ColumnValue<String, String> keyHash(String? value) => _is.ColumnValue(
    table.keyHash,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastUsedAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastUsedAt,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );
}

class AgentKeyTable extends _is.Table<int?> {
  AgentKeyTable({super.tableRelation}) : super(tableName: 'agent_key') {
    updateTable = AgentKeyUpdateTable(this);
    agentName = _is.ColumnString(
      'agentName',
      this,
    );
    keyPrefix = _is.ColumnString(
      'keyPrefix',
      this,
    );
    keyHash = _is.ColumnString(
      'keyHash',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    lastUsedAt = _is.ColumnDateTime(
      'lastUsedAt',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
  }

  late final AgentKeyUpdateTable updateTable;

  late final _is.ColumnString agentName;

  late final _is.ColumnString keyPrefix;

  late final _is.ColumnString keyHash;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime lastUsedAt;

  late final _is.ColumnBool isActive;

  @override
  List<_is.Column> get columns => [
    id,
    agentName,
    keyPrefix,
    keyHash,
    createdAt,
    lastUsedAt,
    isActive,
  ];
}

class AgentKeyInclude extends _is.IncludeObject {
  AgentKeyInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AgentKey.t;
}

class AgentKeyIncludeList extends _is.IncludeList {
  AgentKeyIncludeList._({
    _is.WhereExpressionBuilder<AgentKeyTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AgentKey.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AgentKey.t;
}

class AgentKeyRepository {
  const AgentKeyRepository._();

  /// Returns a list of [AgentKey]s matching the given query parameters.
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
  Future<List<AgentKey>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentKeyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentKeyTable>? orderBy,
    _is.OrderByListBuilder<AgentKeyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AgentKey>(
      where: where?.call(AgentKey.t),
      orderBy: orderBy?.call(AgentKey.t),
      orderByList: orderByList?.call(AgentKey.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AgentKey]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AgentKey.t`.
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
  _ida.Stream<List<AgentKey>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentKeyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentKeyTable>? orderBy,
    _is.OrderByListBuilder<AgentKeyTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AgentKey>(
      where: where?.call(AgentKey.t),
      orderBy: orderBy?.call(AgentKey.t),
      orderByList: orderByList?.call(AgentKey.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AgentKey] matching the given query parameters.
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
  Future<AgentKey?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentKeyTable>? where,
    int? offset,
    _is.OrderByBuilder<AgentKeyTable>? orderBy,
    _is.OrderByListBuilder<AgentKeyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AgentKey>(
      where: where?.call(AgentKey.t),
      orderBy: orderBy?.call(AgentKey.t),
      orderByList: orderByList?.call(AgentKey.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AgentKey] by its [id] or null if no such row exists.
  Future<AgentKey?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AgentKey>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AgentKey]s in the list and returns the inserted rows.
  ///
  /// The returned [AgentKey]s will have their `id` fields set.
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
  Future<List<AgentKey>> insert(
    _is.DatabaseSession session,
    List<AgentKey> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AgentKey>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AgentKey] and returns the inserted row.
  ///
  /// The returned [AgentKey] will have its `id` field set.
  Future<AgentKey> insertRow(
    _is.DatabaseSession session,
    AgentKey row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AgentKey>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AgentKey]s in the list and returns the resulting rows.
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
  /// The returned [AgentKey]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AgentKey>> upsert(
    _is.DatabaseSession session,
    List<AgentKey> rows, {
    required _is.ColumnSelections<AgentKeyTable> conflictColumns,
    _is.ColumnSelections<AgentKeyTable>? updateColumns,
    _is.WhereExpressionBuilder<AgentKeyTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AgentKey>(
      rows,
      conflictColumns: conflictColumns(AgentKey.t),
      updateColumns: updateColumns?.call(AgentKey.t),
      updateWhere: updateWhere?.call(AgentKey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AgentKey] and returns the resulting row.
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
  /// The returned [AgentKey] will have its `id` field set.
  Future<AgentKey?> upsertRow(
    _is.DatabaseSession session,
    AgentKey row, {
    required _is.ColumnSelections<AgentKeyTable> conflictColumns,
    _is.ColumnSelections<AgentKeyTable>? updateColumns,
    _is.WhereExpressionBuilder<AgentKeyTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AgentKey>(
      row,
      conflictColumns: conflictColumns(AgentKey.t),
      updateColumns: updateColumns?.call(AgentKey.t),
      updateWhere: updateWhere?.call(AgentKey.t),
      transaction: transaction,
    );
  }

  /// Updates all [AgentKey]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AgentKey>> update(
    _is.DatabaseSession session,
    List<AgentKey> rows, {
    _is.ColumnSelections<AgentKeyTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AgentKey>(
      rows,
      columns: columns?.call(AgentKey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AgentKey]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AgentKey> updateRow(
    _is.DatabaseSession session,
    AgentKey row, {
    _is.ColumnSelections<AgentKeyTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AgentKey>(
      row,
      columns: columns?.call(AgentKey.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AgentKey] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AgentKey?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AgentKeyUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AgentKey>(
      id,
      columnValues: columnValues(AgentKey.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AgentKey]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AgentKey>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AgentKeyUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AgentKeyTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AgentKeyTable>? orderBy,
    _is.OrderByListBuilder<AgentKeyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AgentKey>(
      columnValues: columnValues(AgentKey.t.updateTable),
      where: where(AgentKey.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AgentKey.t),
      orderByList: orderByList?.call(AgentKey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AgentKey]s in the list and returns the deleted rows.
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
  Future<List<AgentKey>> delete(
    _is.DatabaseSession session,
    List<AgentKey> rows, {
    _is.OrderByBuilder<AgentKeyTable>? orderBy,
    _is.OrderByListBuilder<AgentKeyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AgentKey>(
      rows,
      orderBy: orderBy?.call(AgentKey.t),
      orderByList: orderByList?.call(AgentKey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AgentKey].
  Future<AgentKey> deleteRow(
    _is.DatabaseSession session,
    AgentKey row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AgentKey>(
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
  Future<List<AgentKey>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AgentKeyTable> where,
    _is.OrderByBuilder<AgentKeyTable>? orderBy,
    _is.OrderByListBuilder<AgentKeyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AgentKey>(
      where: where(AgentKey.t),
      orderBy: orderBy?.call(AgentKey.t),
      orderByList: orderByList?.call(AgentKey.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AgentKeyTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AgentKey>(
      where: where?.call(AgentKey.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AgentKey] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AgentKeyTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AgentKey>(
      where: where(AgentKey.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
