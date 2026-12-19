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
import 'contribution_status.dart' as _isk14qc9;
import 'credibility_label.dart' as _ikmt34nj;
import 'moderation_action.dart' as _isprad2t;

/// Immutable audit record for every moderation decision on a contribution.
abstract class ModerationRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ModerationRecord._({
    this.id,
    required this.contributionId,
    required this.moderatorUserId,
    required this.action,
    required this.previousStatus,
    required this.newStatus,
    this.assignedCredibilityLabel,
    this.publishedStoryId,
    this.reason,
    required this.createdAt,
  });

  factory ModerationRecord({
    int? id,
    required int contributionId,
    required _is.UuidValue moderatorUserId,
    required _isprad2t.ModerationAction action,
    required _isk14qc9.ContributionStatus previousStatus,
    required _isk14qc9.ContributionStatus newStatus,
    _ikmt34nj.CredibilityLabel? assignedCredibilityLabel,
    int? publishedStoryId,
    String? reason,
    required DateTime createdAt,
  }) = _ModerationRecordImpl;

  factory ModerationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationRecord(
      id: jsonSerialization['id'] as int?,
      contributionId: jsonSerialization['contributionId'] as int,
      moderatorUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['moderatorUserId'],
      ),
      action: _isprad2t.ModerationAction.fromJson(
        (jsonSerialization['action'] as String),
      ),
      previousStatus: _isk14qc9.ContributionStatus.fromJson(
        (jsonSerialization['previousStatus'] as String),
      ),
      newStatus: _isk14qc9.ContributionStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      assignedCredibilityLabel:
          jsonSerialization['assignedCredibilityLabel'] == null
          ? null
          : _ikmt34nj.CredibilityLabel.fromJson(
              (jsonSerialization['assignedCredibilityLabel'] as String),
            ),
      publishedStoryId: jsonSerialization['publishedStoryId'] as int?,
      reason: jsonSerialization['reason'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = ModerationRecordTable();

  static const db = ModerationRecordRepository._();

  @override
  int? id;

  int contributionId;

  _is.UuidValue moderatorUserId;

  _isprad2t.ModerationAction action;

  _isk14qc9.ContributionStatus previousStatus;

  _isk14qc9.ContributionStatus newStatus;

  _ikmt34nj.CredibilityLabel? assignedCredibilityLabel;

  int? publishedStoryId;

  String? reason;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ModerationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ModerationRecord copyWith({
    int? id,
    int? contributionId,
    _is.UuidValue? moderatorUserId,
    _isprad2t.ModerationAction? action,
    _isk14qc9.ContributionStatus? previousStatus,
    _isk14qc9.ContributionStatus? newStatus,
    _ikmt34nj.CredibilityLabel? assignedCredibilityLabel,
    int? publishedStoryId,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationRecord',
      if (id != null) 'id': id,
      'contributionId': contributionId,
      'moderatorUserId': moderatorUserId.toJson(),
      'action': action.toJson(),
      'previousStatus': previousStatus.toJson(),
      'newStatus': newStatus.toJson(),
      if (assignedCredibilityLabel != null)
        'assignedCredibilityLabel': assignedCredibilityLabel?.toJson(),
      if (publishedStoryId != null) 'publishedStoryId': publishedStoryId,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationRecord',
      if (id != null) 'id': id,
      'contributionId': contributionId,
      'moderatorUserId': moderatorUserId.toJson(),
      'action': action.toJson(),
      'previousStatus': previousStatus.toJson(),
      'newStatus': newStatus.toJson(),
      if (assignedCredibilityLabel != null)
        'assignedCredibilityLabel': assignedCredibilityLabel?.toJson(),
      if (publishedStoryId != null) 'publishedStoryId': publishedStoryId,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  static ModerationRecordInclude include() {
    return ModerationRecordInclude._();
  }

  static ModerationRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ModerationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationRecordTable>? orderBy,
    _is.OrderByListBuilder<ModerationRecordTable>? orderByList,
    ModerationRecordInclude? include,
  }) {
    return ModerationRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationRecord.t),
      orderByList: orderByList?.call(ModerationRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationRecordImpl extends ModerationRecord {
  _ModerationRecordImpl({
    int? id,
    required int contributionId,
    required _is.UuidValue moderatorUserId,
    required _isprad2t.ModerationAction action,
    required _isk14qc9.ContributionStatus previousStatus,
    required _isk14qc9.ContributionStatus newStatus,
    _ikmt34nj.CredibilityLabel? assignedCredibilityLabel,
    int? publishedStoryId,
    String? reason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         contributionId: contributionId,
         moderatorUserId: moderatorUserId,
         action: action,
         previousStatus: previousStatus,
         newStatus: newStatus,
         assignedCredibilityLabel: assignedCredibilityLabel,
         publishedStoryId: publishedStoryId,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ModerationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ModerationRecord copyWith({
    Object? id = _Undefined,
    int? contributionId,
    _is.UuidValue? moderatorUserId,
    _isprad2t.ModerationAction? action,
    _isk14qc9.ContributionStatus? previousStatus,
    _isk14qc9.ContributionStatus? newStatus,
    Object? assignedCredibilityLabel = _Undefined,
    Object? publishedStoryId = _Undefined,
    Object? reason = _Undefined,
    DateTime? createdAt,
  }) {
    return ModerationRecord(
      id: id is int? ? id : this.id,
      contributionId: contributionId ?? this.contributionId,
      moderatorUserId: moderatorUserId ?? this.moderatorUserId,
      action: action ?? this.action,
      previousStatus: previousStatus ?? this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      assignedCredibilityLabel:
          assignedCredibilityLabel is _ikmt34nj.CredibilityLabel?
          ? assignedCredibilityLabel
          : this.assignedCredibilityLabel,
      publishedStoryId: publishedStoryId is int?
          ? publishedStoryId
          : this.publishedStoryId,
      reason: reason is String? ? reason : this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ModerationRecordUpdateTable
    extends _is.UpdateTable<ModerationRecordTable> {
  ModerationRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> contributionId(int value) => _is.ColumnValue(
    table.contributionId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> moderatorUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.moderatorUserId,
    value,
  );

  _is.ColumnValue<_isprad2t.ModerationAction, _isprad2t.ModerationAction>
  action(_isprad2t.ModerationAction value) => _is.ColumnValue(
    table.action,
    value,
  );

  _is.ColumnValue<_isk14qc9.ContributionStatus, _isk14qc9.ContributionStatus>
  previousStatus(_isk14qc9.ContributionStatus value) => _is.ColumnValue(
    table.previousStatus,
    value,
  );

  _is.ColumnValue<_isk14qc9.ContributionStatus, _isk14qc9.ContributionStatus>
  newStatus(_isk14qc9.ContributionStatus value) => _is.ColumnValue(
    table.newStatus,
    value,
  );

  _is.ColumnValue<_ikmt34nj.CredibilityLabel, _ikmt34nj.CredibilityLabel>
  assignedCredibilityLabel(_ikmt34nj.CredibilityLabel? value) =>
      _is.ColumnValue(
        table.assignedCredibilityLabel,
        value,
      );

  _is.ColumnValue<int, int> publishedStoryId(int? value) => _is.ColumnValue(
    table.publishedStoryId,
    value,
  );

  _is.ColumnValue<String, String> reason(String? value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ModerationRecordTable extends _is.Table<int?> {
  ModerationRecordTable({super.tableRelation})
    : super(tableName: 'moderation_records') {
    updateTable = ModerationRecordUpdateTable(this);
    contributionId = _is.ColumnInt(
      'contributionId',
      this,
    );
    moderatorUserId = _is.ColumnUuid(
      'moderatorUserId',
      this,
    );
    action = _is.ColumnEnum(
      'action',
      this,
      _is.EnumSerialization.byName,
    );
    previousStatus = _is.ColumnEnum(
      'previousStatus',
      this,
      _is.EnumSerialization.byName,
    );
    newStatus = _is.ColumnEnum(
      'newStatus',
      this,
      _is.EnumSerialization.byName,
    );
    assignedCredibilityLabel = _is.ColumnEnum(
      'assignedCredibilityLabel',
      this,
      _is.EnumSerialization.byName,
    );
    publishedStoryId = _is.ColumnInt(
      'publishedStoryId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ModerationRecordUpdateTable updateTable;

  late final _is.ColumnInt contributionId;

  late final _is.ColumnUuid moderatorUserId;

  late final _is.ColumnEnum<_isprad2t.ModerationAction> action;

  late final _is.ColumnEnum<_isk14qc9.ContributionStatus> previousStatus;

  late final _is.ColumnEnum<_isk14qc9.ContributionStatus> newStatus;

  late final _is.ColumnEnum<_ikmt34nj.CredibilityLabel>
  assignedCredibilityLabel;

  late final _is.ColumnInt publishedStoryId;

  late final _is.ColumnString reason;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    contributionId,
    moderatorUserId,
    action,
    previousStatus,
    newStatus,
    assignedCredibilityLabel,
    publishedStoryId,
    reason,
    createdAt,
  ];
}

class ModerationRecordInclude extends _is.IncludeObject {
  ModerationRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ModerationRecord.t;
}

class ModerationRecordIncludeList extends _is.IncludeList {
  ModerationRecordIncludeList._({
    _is.WhereExpressionBuilder<ModerationRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ModerationRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ModerationRecord.t;
}

class ModerationRecordRepository {
  const ModerationRecordRepository._();

  /// Returns a list of [ModerationRecord]s matching the given query parameters.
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
  Future<List<ModerationRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationRecordTable>? orderBy,
    _is.OrderByListBuilder<ModerationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ModerationRecord>(
      where: where?.call(ModerationRecord.t),
      orderBy: orderBy?.call(ModerationRecord.t),
      orderByList: orderByList?.call(ModerationRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ModerationRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ModerationRecord.t`.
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
  _ida.Stream<List<ModerationRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationRecordTable>? orderBy,
    _is.OrderByListBuilder<ModerationRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ModerationRecord>(
      where: where?.call(ModerationRecord.t),
      orderBy: orderBy?.call(ModerationRecord.t),
      orderByList: orderByList?.call(ModerationRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ModerationRecord] matching the given query parameters.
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
  Future<ModerationRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ModerationRecordTable>? orderBy,
    _is.OrderByListBuilder<ModerationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ModerationRecord>(
      where: where?.call(ModerationRecord.t),
      orderBy: orderBy?.call(ModerationRecord.t),
      orderByList: orderByList?.call(ModerationRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ModerationRecord] by its [id] or null if no such row exists.
  Future<ModerationRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ModerationRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ModerationRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ModerationRecord]s will have their `id` fields set.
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
  Future<List<ModerationRecord>> insert(
    _is.DatabaseSession session,
    List<ModerationRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ModerationRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ModerationRecord] and returns the inserted row.
  ///
  /// The returned [ModerationRecord] will have its `id` field set.
  Future<ModerationRecord> insertRow(
    _is.DatabaseSession session,
    ModerationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ModerationRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ModerationRecord]s in the list and returns the resulting rows.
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
  /// The returned [ModerationRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationRecord>> upsert(
    _is.DatabaseSession session,
    List<ModerationRecord> rows, {
    required _is.ColumnSelections<ModerationRecordTable> conflictColumns,
    _is.ColumnSelections<ModerationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ModerationRecord>(
      rows,
      conflictColumns: conflictColumns(ModerationRecord.t),
      updateColumns: updateColumns?.call(ModerationRecord.t),
      updateWhere: updateWhere?.call(ModerationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ModerationRecord] and returns the resulting row.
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
  /// The returned [ModerationRecord] will have its `id` field set.
  Future<ModerationRecord?> upsertRow(
    _is.DatabaseSession session,
    ModerationRecord row, {
    required _is.ColumnSelections<ModerationRecordTable> conflictColumns,
    _is.ColumnSelections<ModerationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ModerationRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ModerationRecord>(
      row,
      conflictColumns: conflictColumns(ModerationRecord.t),
      updateColumns: updateColumns?.call(ModerationRecord.t),
      updateWhere: updateWhere?.call(ModerationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationRecord>> update(
    _is.DatabaseSession session,
    List<ModerationRecord> rows, {
    _is.ColumnSelections<ModerationRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ModerationRecord>(
      rows,
      columns: columns?.call(ModerationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ModerationRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ModerationRecord> updateRow(
    _is.DatabaseSession session,
    ModerationRecord row, {
    _is.ColumnSelections<ModerationRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ModerationRecord>(
      row,
      columns: columns?.call(ModerationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ModerationRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ModerationRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ModerationRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ModerationRecord>(
      id,
      columnValues: columnValues(ModerationRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ModerationRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ModerationRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ModerationRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ModerationRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ModerationRecordTable>? orderBy,
    _is.OrderByListBuilder<ModerationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ModerationRecord>(
      columnValues: columnValues(ModerationRecord.t.updateTable),
      where: where(ModerationRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ModerationRecord.t),
      orderByList: orderByList?.call(ModerationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ModerationRecord]s in the list and returns the deleted rows.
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
  Future<List<ModerationRecord>> delete(
    _is.DatabaseSession session,
    List<ModerationRecord> rows, {
    _is.OrderByBuilder<ModerationRecordTable>? orderBy,
    _is.OrderByListBuilder<ModerationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ModerationRecord>(
      rows,
      orderBy: orderBy?.call(ModerationRecord.t),
      orderByList: orderByList?.call(ModerationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ModerationRecord].
  Future<ModerationRecord> deleteRow(
    _is.DatabaseSession session,
    ModerationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ModerationRecord>(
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
  Future<List<ModerationRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationRecordTable> where,
    _is.OrderByBuilder<ModerationRecordTable>? orderBy,
    _is.OrderByListBuilder<ModerationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ModerationRecord>(
      where: where(ModerationRecord.t),
      orderBy: orderBy?.call(ModerationRecord.t),
      orderByList: orderByList?.call(ModerationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ModerationRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ModerationRecord>(
      where: where?.call(ModerationRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ModerationRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ModerationRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ModerationRecord>(
      where: where(ModerationRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
