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

/// App-specific profile metadata linked 1:1 to a Serverpod Auth user.
abstract class YugmoraUserProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  YugmoraUserProfile._({
    this.id,
    required this.authUserId,
    this.preferredLanguage,
    this.bio,
    required this.createdAt,
    required this.updatedAt,
  });

  factory YugmoraUserProfile({
    int? id,
    required _is.UuidValue authUserId,
    String? preferredLanguage,
    String? bio,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _YugmoraUserProfileImpl;

  factory YugmoraUserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return YugmoraUserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      preferredLanguage: jsonSerialization['preferredLanguage'] as String?,
      bio: jsonSerialization['bio'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = YugmoraUserProfileTable();

  static const db = YugmoraUserProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  String? preferredLanguage;

  String? bio;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [YugmoraUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  YugmoraUserProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    String? preferredLanguage,
    String? bio,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'YugmoraUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (preferredLanguage != null) 'preferredLanguage': preferredLanguage,
      if (bio != null) 'bio': bio,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'YugmoraUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (preferredLanguage != null) 'preferredLanguage': preferredLanguage,
      if (bio != null) 'bio': bio,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static YugmoraUserProfileInclude include() {
    return YugmoraUserProfileInclude._();
  }

  static YugmoraUserProfileIncludeList includeList({
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<YugmoraUserProfileTable>? orderBy,
    _is.OrderByListBuilder<YugmoraUserProfileTable>? orderByList,
    YugmoraUserProfileInclude? include,
  }) {
    return YugmoraUserProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(YugmoraUserProfile.t),
      orderByList: orderByList?.call(YugmoraUserProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _YugmoraUserProfileImpl extends YugmoraUserProfile {
  _YugmoraUserProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    String? preferredLanguage,
    String? bio,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         preferredLanguage: preferredLanguage,
         bio: bio,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [YugmoraUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  YugmoraUserProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    Object? preferredLanguage = _Undefined,
    Object? bio = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return YugmoraUserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      preferredLanguage: preferredLanguage is String?
          ? preferredLanguage
          : this.preferredLanguage,
      bio: bio is String? ? bio : this.bio,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class YugmoraUserProfileUpdateTable
    extends _is.UpdateTable<YugmoraUserProfileTable> {
  YugmoraUserProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> preferredLanguage(String? value) =>
      _is.ColumnValue(
        table.preferredLanguage,
        value,
      );

  _is.ColumnValue<String, String> bio(String? value) => _is.ColumnValue(
    table.bio,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class YugmoraUserProfileTable extends _is.Table<int?> {
  YugmoraUserProfileTable({super.tableRelation})
    : super(tableName: 'yugmora_user_profiles') {
    updateTable = YugmoraUserProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    preferredLanguage = _is.ColumnString(
      'preferredLanguage',
      this,
    );
    bio = _is.ColumnString(
      'bio',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final YugmoraUserProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString preferredLanguage;

  late final _is.ColumnString bio;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    preferredLanguage,
    bio,
    createdAt,
    updatedAt,
  ];
}

class YugmoraUserProfileInclude extends _is.IncludeObject {
  YugmoraUserProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => YugmoraUserProfile.t;
}

class YugmoraUserProfileIncludeList extends _is.IncludeList {
  YugmoraUserProfileIncludeList._({
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(YugmoraUserProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => YugmoraUserProfile.t;
}

class YugmoraUserProfileRepository {
  const YugmoraUserProfileRepository._();

  /// Returns a list of [YugmoraUserProfile]s matching the given query parameters.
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
  Future<List<YugmoraUserProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<YugmoraUserProfileTable>? orderBy,
    _is.OrderByListBuilder<YugmoraUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<YugmoraUserProfile>(
      where: where?.call(YugmoraUserProfile.t),
      orderBy: orderBy?.call(YugmoraUserProfile.t),
      orderByList: orderByList?.call(YugmoraUserProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [YugmoraUserProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `YugmoraUserProfile.t`.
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
  _ida.Stream<List<YugmoraUserProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<YugmoraUserProfileTable>? orderBy,
    _is.OrderByListBuilder<YugmoraUserProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<YugmoraUserProfile>(
      where: where?.call(YugmoraUserProfile.t),
      orderBy: orderBy?.call(YugmoraUserProfile.t),
      orderByList: orderByList?.call(YugmoraUserProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [YugmoraUserProfile] matching the given query parameters.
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
  Future<YugmoraUserProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<YugmoraUserProfileTable>? orderBy,
    _is.OrderByListBuilder<YugmoraUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<YugmoraUserProfile>(
      where: where?.call(YugmoraUserProfile.t),
      orderBy: orderBy?.call(YugmoraUserProfile.t),
      orderByList: orderByList?.call(YugmoraUserProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [YugmoraUserProfile] by its [id] or null if no such row exists.
  Future<YugmoraUserProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<YugmoraUserProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [YugmoraUserProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [YugmoraUserProfile]s will have their `id` fields set.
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
  Future<List<YugmoraUserProfile>> insert(
    _is.DatabaseSession session,
    List<YugmoraUserProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<YugmoraUserProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [YugmoraUserProfile] and returns the inserted row.
  ///
  /// The returned [YugmoraUserProfile] will have its `id` field set.
  Future<YugmoraUserProfile> insertRow(
    _is.DatabaseSession session,
    YugmoraUserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<YugmoraUserProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [YugmoraUserProfile]s in the list and returns the resulting rows.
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
  /// The returned [YugmoraUserProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<YugmoraUserProfile>> upsert(
    _is.DatabaseSession session,
    List<YugmoraUserProfile> rows, {
    required _is.ColumnSelections<YugmoraUserProfileTable> conflictColumns,
    _is.ColumnSelections<YugmoraUserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<YugmoraUserProfile>(
      rows,
      conflictColumns: conflictColumns(YugmoraUserProfile.t),
      updateColumns: updateColumns?.call(YugmoraUserProfile.t),
      updateWhere: updateWhere?.call(YugmoraUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [YugmoraUserProfile] and returns the resulting row.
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
  /// The returned [YugmoraUserProfile] will have its `id` field set.
  Future<YugmoraUserProfile?> upsertRow(
    _is.DatabaseSession session,
    YugmoraUserProfile row, {
    required _is.ColumnSelections<YugmoraUserProfileTable> conflictColumns,
    _is.ColumnSelections<YugmoraUserProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<YugmoraUserProfile>(
      row,
      conflictColumns: conflictColumns(YugmoraUserProfile.t),
      updateColumns: updateColumns?.call(YugmoraUserProfile.t),
      updateWhere: updateWhere?.call(YugmoraUserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [YugmoraUserProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<YugmoraUserProfile>> update(
    _is.DatabaseSession session,
    List<YugmoraUserProfile> rows, {
    _is.ColumnSelections<YugmoraUserProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<YugmoraUserProfile>(
      rows,
      columns: columns?.call(YugmoraUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [YugmoraUserProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<YugmoraUserProfile> updateRow(
    _is.DatabaseSession session,
    YugmoraUserProfile row, {
    _is.ColumnSelections<YugmoraUserProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<YugmoraUserProfile>(
      row,
      columns: columns?.call(YugmoraUserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [YugmoraUserProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<YugmoraUserProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<YugmoraUserProfileUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<YugmoraUserProfile>(
      id,
      columnValues: columnValues(YugmoraUserProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [YugmoraUserProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<YugmoraUserProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<YugmoraUserProfileUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<YugmoraUserProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<YugmoraUserProfileTable>? orderBy,
    _is.OrderByListBuilder<YugmoraUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<YugmoraUserProfile>(
      columnValues: columnValues(YugmoraUserProfile.t.updateTable),
      where: where(YugmoraUserProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(YugmoraUserProfile.t),
      orderByList: orderByList?.call(YugmoraUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [YugmoraUserProfile]s in the list and returns the deleted rows.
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
  Future<List<YugmoraUserProfile>> delete(
    _is.DatabaseSession session,
    List<YugmoraUserProfile> rows, {
    _is.OrderByBuilder<YugmoraUserProfileTable>? orderBy,
    _is.OrderByListBuilder<YugmoraUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<YugmoraUserProfile>(
      rows,
      orderBy: orderBy?.call(YugmoraUserProfile.t),
      orderByList: orderByList?.call(YugmoraUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [YugmoraUserProfile].
  Future<YugmoraUserProfile> deleteRow(
    _is.DatabaseSession session,
    YugmoraUserProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<YugmoraUserProfile>(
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
  Future<List<YugmoraUserProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<YugmoraUserProfileTable> where,
    _is.OrderByBuilder<YugmoraUserProfileTable>? orderBy,
    _is.OrderByListBuilder<YugmoraUserProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<YugmoraUserProfile>(
      where: where(YugmoraUserProfile.t),
      orderBy: orderBy?.call(YugmoraUserProfile.t),
      orderByList: orderByList?.call(YugmoraUserProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<YugmoraUserProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<YugmoraUserProfile>(
      where: where?.call(YugmoraUserProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [YugmoraUserProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<YugmoraUserProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<YugmoraUserProfile>(
      where: where(YugmoraUserProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
