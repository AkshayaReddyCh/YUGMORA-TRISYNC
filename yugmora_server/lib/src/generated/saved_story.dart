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

/// Bookmark linking an authenticated user to a published Story.
abstract class SavedStory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SavedStory._({
    this.id,
    required this.userId,
    required this.storyId,
    required this.createdAt,
  });

  factory SavedStory({
    int? id,
    required _is.UuidValue userId,
    required int storyId,
    required DateTime createdAt,
  }) = _SavedStoryImpl;

  factory SavedStory.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedStory(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      storyId: jsonSerialization['storyId'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = SavedStoryTable();

  static const db = SavedStoryRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int storyId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SavedStory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SavedStory copyWith({
    int? id,
    _is.UuidValue? userId,
    int? storyId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedStory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'storyId': storyId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedStory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'storyId': storyId,
      'createdAt': createdAt.toJson(),
    };
  }

  static SavedStoryInclude include() {
    return SavedStoryInclude._();
  }

  static SavedStoryIncludeList includeList({
    _is.WhereExpressionBuilder<SavedStoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedStoryTable>? orderBy,
    _is.OrderByListBuilder<SavedStoryTable>? orderByList,
    SavedStoryInclude? include,
  }) {
    return SavedStoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedStory.t),
      orderByList: orderByList?.call(SavedStory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedStoryImpl extends SavedStory {
  _SavedStoryImpl({
    int? id,
    required _is.UuidValue userId,
    required int storyId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         storyId: storyId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavedStory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SavedStory copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    int? storyId,
    DateTime? createdAt,
  }) {
    return SavedStory(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      storyId: storyId ?? this.storyId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SavedStoryUpdateTable extends _is.UpdateTable<SavedStoryTable> {
  SavedStoryUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> storyId(int value) => _is.ColumnValue(
    table.storyId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SavedStoryTable extends _is.Table<int?> {
  SavedStoryTable({super.tableRelation}) : super(tableName: 'saved_stories') {
    updateTable = SavedStoryUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    storyId = _is.ColumnInt(
      'storyId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final SavedStoryUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt storyId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    storyId,
    createdAt,
  ];
}

class SavedStoryInclude extends _is.IncludeObject {
  SavedStoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SavedStory.t;
}

class SavedStoryIncludeList extends _is.IncludeList {
  SavedStoryIncludeList._({
    _is.WhereExpressionBuilder<SavedStoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SavedStory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SavedStory.t;
}

class SavedStoryRepository {
  const SavedStoryRepository._();

  /// Returns a list of [SavedStory]s matching the given query parameters.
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
  Future<List<SavedStory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedStoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedStoryTable>? orderBy,
    _is.OrderByListBuilder<SavedStoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SavedStory>(
      where: where?.call(SavedStory.t),
      orderBy: orderBy?.call(SavedStory.t),
      orderByList: orderByList?.call(SavedStory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SavedStory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SavedStory.t`.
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
  _ida.Stream<List<SavedStory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedStoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedStoryTable>? orderBy,
    _is.OrderByListBuilder<SavedStoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SavedStory>(
      where: where?.call(SavedStory.t),
      orderBy: orderBy?.call(SavedStory.t),
      orderByList: orderByList?.call(SavedStory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SavedStory] matching the given query parameters.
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
  Future<SavedStory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedStoryTable>? where,
    int? offset,
    _is.OrderByBuilder<SavedStoryTable>? orderBy,
    _is.OrderByListBuilder<SavedStoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SavedStory>(
      where: where?.call(SavedStory.t),
      orderBy: orderBy?.call(SavedStory.t),
      orderByList: orderByList?.call(SavedStory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SavedStory] by its [id] or null if no such row exists.
  Future<SavedStory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SavedStory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SavedStory]s in the list and returns the inserted rows.
  ///
  /// The returned [SavedStory]s will have their `id` fields set.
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
  Future<List<SavedStory>> insert(
    _is.DatabaseSession session,
    List<SavedStory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SavedStory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SavedStory] and returns the inserted row.
  ///
  /// The returned [SavedStory] will have its `id` field set.
  Future<SavedStory> insertRow(
    _is.DatabaseSession session,
    SavedStory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SavedStory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SavedStory]s in the list and returns the resulting rows.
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
  /// The returned [SavedStory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedStory>> upsert(
    _is.DatabaseSession session,
    List<SavedStory> rows, {
    required _is.ColumnSelections<SavedStoryTable> conflictColumns,
    _is.ColumnSelections<SavedStoryTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedStoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SavedStory>(
      rows,
      conflictColumns: conflictColumns(SavedStory.t),
      updateColumns: updateColumns?.call(SavedStory.t),
      updateWhere: updateWhere?.call(SavedStory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SavedStory] and returns the resulting row.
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
  /// The returned [SavedStory] will have its `id` field set.
  Future<SavedStory?> upsertRow(
    _is.DatabaseSession session,
    SavedStory row, {
    required _is.ColumnSelections<SavedStoryTable> conflictColumns,
    _is.ColumnSelections<SavedStoryTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedStoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SavedStory>(
      row,
      conflictColumns: conflictColumns(SavedStory.t),
      updateColumns: updateColumns?.call(SavedStory.t),
      updateWhere: updateWhere?.call(SavedStory.t),
      transaction: transaction,
    );
  }

  /// Updates all [SavedStory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedStory>> update(
    _is.DatabaseSession session,
    List<SavedStory> rows, {
    _is.ColumnSelections<SavedStoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SavedStory>(
      rows,
      columns: columns?.call(SavedStory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SavedStory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SavedStory> updateRow(
    _is.DatabaseSession session,
    SavedStory row, {
    _is.ColumnSelections<SavedStoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SavedStory>(
      row,
      columns: columns?.call(SavedStory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SavedStory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SavedStory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SavedStoryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SavedStory>(
      id,
      columnValues: columnValues(SavedStory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SavedStory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedStory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SavedStoryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SavedStoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedStoryTable>? orderBy,
    _is.OrderByListBuilder<SavedStoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SavedStory>(
      columnValues: columnValues(SavedStory.t.updateTable),
      where: where(SavedStory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedStory.t),
      orderByList: orderByList?.call(SavedStory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SavedStory]s in the list and returns the deleted rows.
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
  Future<List<SavedStory>> delete(
    _is.DatabaseSession session,
    List<SavedStory> rows, {
    _is.OrderByBuilder<SavedStoryTable>? orderBy,
    _is.OrderByListBuilder<SavedStoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SavedStory>(
      rows,
      orderBy: orderBy?.call(SavedStory.t),
      orderByList: orderByList?.call(SavedStory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SavedStory].
  Future<SavedStory> deleteRow(
    _is.DatabaseSession session,
    SavedStory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SavedStory>(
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
  Future<List<SavedStory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedStoryTable> where,
    _is.OrderByBuilder<SavedStoryTable>? orderBy,
    _is.OrderByListBuilder<SavedStoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SavedStory>(
      where: where(SavedStory.t),
      orderBy: orderBy?.call(SavedStory.t),
      orderByList: orderByList?.call(SavedStory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedStoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SavedStory>(
      where: where?.call(SavedStory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SavedStory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedStoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SavedStory>(
      where: where(SavedStory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
