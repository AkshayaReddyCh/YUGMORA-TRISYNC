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
import 'evidence_source_type.dart' as _ih7exmaf;

/// Published provenance record linking a Story to its supporting ContributionEvidence.
abstract class StorySource
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StorySource._({
    this.id,
    required this.storyId,
    this.contributionEvidenceId,
    required this.sourceType,
    required this.title,
    this.url,
    this.authorOrPublisher,
    this.excerpt,
    this.licenseNote,
    this.mediaAssetId,
    required this.createdAt,
  });

  factory StorySource({
    int? id,
    required int storyId,
    int? contributionEvidenceId,
    required _ih7exmaf.EvidenceSourceType sourceType,
    required String title,
    String? url,
    String? authorOrPublisher,
    String? excerpt,
    String? licenseNote,
    int? mediaAssetId,
    required DateTime createdAt,
  }) = _StorySourceImpl;

  factory StorySource.fromJson(Map<String, dynamic> jsonSerialization) {
    return StorySource(
      id: jsonSerialization['id'] as int?,
      storyId: jsonSerialization['storyId'] as int,
      contributionEvidenceId:
          jsonSerialization['contributionEvidenceId'] as int?,
      sourceType: _ih7exmaf.EvidenceSourceType.fromJson(
        (jsonSerialization['sourceType'] as String),
      ),
      title: jsonSerialization['title'] as String,
      url: jsonSerialization['url'] as String?,
      authorOrPublisher: jsonSerialization['authorOrPublisher'] as String?,
      excerpt: jsonSerialization['excerpt'] as String?,
      licenseNote: jsonSerialization['licenseNote'] as String?,
      mediaAssetId: jsonSerialization['mediaAssetId'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = StorySourceTable();

  static const db = StorySourceRepository._();

  @override
  int? id;

  int storyId;

  int? contributionEvidenceId;

  _ih7exmaf.EvidenceSourceType sourceType;

  String title;

  String? url;

  String? authorOrPublisher;

  String? excerpt;

  String? licenseNote;

  int? mediaAssetId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StorySource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StorySource copyWith({
    int? id,
    int? storyId,
    int? contributionEvidenceId,
    _ih7exmaf.EvidenceSourceType? sourceType,
    String? title,
    String? url,
    String? authorOrPublisher,
    String? excerpt,
    String? licenseNote,
    int? mediaAssetId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StorySource',
      if (id != null) 'id': id,
      'storyId': storyId,
      if (contributionEvidenceId != null)
        'contributionEvidenceId': contributionEvidenceId,
      'sourceType': sourceType.toJson(),
      'title': title,
      if (url != null) 'url': url,
      if (authorOrPublisher != null) 'authorOrPublisher': authorOrPublisher,
      if (excerpt != null) 'excerpt': excerpt,
      if (licenseNote != null) 'licenseNote': licenseNote,
      if (mediaAssetId != null) 'mediaAssetId': mediaAssetId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StorySource',
      if (id != null) 'id': id,
      'storyId': storyId,
      if (contributionEvidenceId != null)
        'contributionEvidenceId': contributionEvidenceId,
      'sourceType': sourceType.toJson(),
      'title': title,
      if (url != null) 'url': url,
      if (authorOrPublisher != null) 'authorOrPublisher': authorOrPublisher,
      if (excerpt != null) 'excerpt': excerpt,
      if (licenseNote != null) 'licenseNote': licenseNote,
      if (mediaAssetId != null) 'mediaAssetId': mediaAssetId,
      'createdAt': createdAt.toJson(),
    };
  }

  static StorySourceInclude include() {
    return StorySourceInclude._();
  }

  static StorySourceIncludeList includeList({
    _is.WhereExpressionBuilder<StorySourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StorySourceTable>? orderBy,
    _is.OrderByListBuilder<StorySourceTable>? orderByList,
    StorySourceInclude? include,
  }) {
    return StorySourceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StorySource.t),
      orderByList: orderByList?.call(StorySource.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StorySourceImpl extends StorySource {
  _StorySourceImpl({
    int? id,
    required int storyId,
    int? contributionEvidenceId,
    required _ih7exmaf.EvidenceSourceType sourceType,
    required String title,
    String? url,
    String? authorOrPublisher,
    String? excerpt,
    String? licenseNote,
    int? mediaAssetId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         storyId: storyId,
         contributionEvidenceId: contributionEvidenceId,
         sourceType: sourceType,
         title: title,
         url: url,
         authorOrPublisher: authorOrPublisher,
         excerpt: excerpt,
         licenseNote: licenseNote,
         mediaAssetId: mediaAssetId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StorySource]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StorySource copyWith({
    Object? id = _Undefined,
    int? storyId,
    Object? contributionEvidenceId = _Undefined,
    _ih7exmaf.EvidenceSourceType? sourceType,
    String? title,
    Object? url = _Undefined,
    Object? authorOrPublisher = _Undefined,
    Object? excerpt = _Undefined,
    Object? licenseNote = _Undefined,
    Object? mediaAssetId = _Undefined,
    DateTime? createdAt,
  }) {
    return StorySource(
      id: id is int? ? id : this.id,
      storyId: storyId ?? this.storyId,
      contributionEvidenceId: contributionEvidenceId is int?
          ? contributionEvidenceId
          : this.contributionEvidenceId,
      sourceType: sourceType ?? this.sourceType,
      title: title ?? this.title,
      url: url is String? ? url : this.url,
      authorOrPublisher: authorOrPublisher is String?
          ? authorOrPublisher
          : this.authorOrPublisher,
      excerpt: excerpt is String? ? excerpt : this.excerpt,
      licenseNote: licenseNote is String? ? licenseNote : this.licenseNote,
      mediaAssetId: mediaAssetId is int? ? mediaAssetId : this.mediaAssetId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StorySourceUpdateTable extends _is.UpdateTable<StorySourceTable> {
  StorySourceUpdateTable(super.table);

  _is.ColumnValue<int, int> storyId(int value) => _is.ColumnValue(
    table.storyId,
    value,
  );

  _is.ColumnValue<int, int> contributionEvidenceId(int? value) =>
      _is.ColumnValue(
        table.contributionEvidenceId,
        value,
      );

  _is.ColumnValue<_ih7exmaf.EvidenceSourceType, _ih7exmaf.EvidenceSourceType>
  sourceType(_ih7exmaf.EvidenceSourceType value) => _is.ColumnValue(
    table.sourceType,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> url(String? value) => _is.ColumnValue(
    table.url,
    value,
  );

  _is.ColumnValue<String, String> authorOrPublisher(String? value) =>
      _is.ColumnValue(
        table.authorOrPublisher,
        value,
      );

  _is.ColumnValue<String, String> excerpt(String? value) => _is.ColumnValue(
    table.excerpt,
    value,
  );

  _is.ColumnValue<String, String> licenseNote(String? value) => _is.ColumnValue(
    table.licenseNote,
    value,
  );

  _is.ColumnValue<int, int> mediaAssetId(int? value) => _is.ColumnValue(
    table.mediaAssetId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StorySourceTable extends _is.Table<int?> {
  StorySourceTable({super.tableRelation}) : super(tableName: 'story_sources') {
    updateTable = StorySourceUpdateTable(this);
    storyId = _is.ColumnInt(
      'storyId',
      this,
    );
    contributionEvidenceId = _is.ColumnInt(
      'contributionEvidenceId',
      this,
    );
    sourceType = _is.ColumnEnum(
      'sourceType',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    url = _is.ColumnString(
      'url',
      this,
    );
    authorOrPublisher = _is.ColumnString(
      'authorOrPublisher',
      this,
    );
    excerpt = _is.ColumnString(
      'excerpt',
      this,
    );
    licenseNote = _is.ColumnString(
      'licenseNote',
      this,
    );
    mediaAssetId = _is.ColumnInt(
      'mediaAssetId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final StorySourceUpdateTable updateTable;

  late final _is.ColumnInt storyId;

  late final _is.ColumnInt contributionEvidenceId;

  late final _is.ColumnEnum<_ih7exmaf.EvidenceSourceType> sourceType;

  late final _is.ColumnString title;

  late final _is.ColumnString url;

  late final _is.ColumnString authorOrPublisher;

  late final _is.ColumnString excerpt;

  late final _is.ColumnString licenseNote;

  late final _is.ColumnInt mediaAssetId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    storyId,
    contributionEvidenceId,
    sourceType,
    title,
    url,
    authorOrPublisher,
    excerpt,
    licenseNote,
    mediaAssetId,
    createdAt,
  ];
}

class StorySourceInclude extends _is.IncludeObject {
  StorySourceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StorySource.t;
}

class StorySourceIncludeList extends _is.IncludeList {
  StorySourceIncludeList._({
    _is.WhereExpressionBuilder<StorySourceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StorySource.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StorySource.t;
}

class StorySourceRepository {
  const StorySourceRepository._();

  /// Returns a list of [StorySource]s matching the given query parameters.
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
  Future<List<StorySource>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StorySourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StorySourceTable>? orderBy,
    _is.OrderByListBuilder<StorySourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StorySource>(
      where: where?.call(StorySource.t),
      orderBy: orderBy?.call(StorySource.t),
      orderByList: orderByList?.call(StorySource.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StorySource]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StorySource.t`.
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
  _ida.Stream<List<StorySource>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StorySourceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StorySourceTable>? orderBy,
    _is.OrderByListBuilder<StorySourceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StorySource>(
      where: where?.call(StorySource.t),
      orderBy: orderBy?.call(StorySource.t),
      orderByList: orderByList?.call(StorySource.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StorySource] matching the given query parameters.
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
  Future<StorySource?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StorySourceTable>? where,
    int? offset,
    _is.OrderByBuilder<StorySourceTable>? orderBy,
    _is.OrderByListBuilder<StorySourceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StorySource>(
      where: where?.call(StorySource.t),
      orderBy: orderBy?.call(StorySource.t),
      orderByList: orderByList?.call(StorySource.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StorySource] by its [id] or null if no such row exists.
  Future<StorySource?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StorySource>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StorySource]s in the list and returns the inserted rows.
  ///
  /// The returned [StorySource]s will have their `id` fields set.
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
  Future<List<StorySource>> insert(
    _is.DatabaseSession session,
    List<StorySource> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StorySource>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StorySource] and returns the inserted row.
  ///
  /// The returned [StorySource] will have its `id` field set.
  Future<StorySource> insertRow(
    _is.DatabaseSession session,
    StorySource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StorySource>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StorySource]s in the list and returns the resulting rows.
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
  /// The returned [StorySource]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StorySource>> upsert(
    _is.DatabaseSession session,
    List<StorySource> rows, {
    required _is.ColumnSelections<StorySourceTable> conflictColumns,
    _is.ColumnSelections<StorySourceTable>? updateColumns,
    _is.WhereExpressionBuilder<StorySourceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StorySource>(
      rows,
      conflictColumns: conflictColumns(StorySource.t),
      updateColumns: updateColumns?.call(StorySource.t),
      updateWhere: updateWhere?.call(StorySource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StorySource] and returns the resulting row.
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
  /// The returned [StorySource] will have its `id` field set.
  Future<StorySource?> upsertRow(
    _is.DatabaseSession session,
    StorySource row, {
    required _is.ColumnSelections<StorySourceTable> conflictColumns,
    _is.ColumnSelections<StorySourceTable>? updateColumns,
    _is.WhereExpressionBuilder<StorySourceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StorySource>(
      row,
      conflictColumns: conflictColumns(StorySource.t),
      updateColumns: updateColumns?.call(StorySource.t),
      updateWhere: updateWhere?.call(StorySource.t),
      transaction: transaction,
    );
  }

  /// Updates all [StorySource]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StorySource>> update(
    _is.DatabaseSession session,
    List<StorySource> rows, {
    _is.ColumnSelections<StorySourceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StorySource>(
      rows,
      columns: columns?.call(StorySource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StorySource]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StorySource> updateRow(
    _is.DatabaseSession session,
    StorySource row, {
    _is.ColumnSelections<StorySourceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StorySource>(
      row,
      columns: columns?.call(StorySource.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StorySource] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StorySource?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StorySourceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StorySource>(
      id,
      columnValues: columnValues(StorySource.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StorySource]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StorySource>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StorySourceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StorySourceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StorySourceTable>? orderBy,
    _is.OrderByListBuilder<StorySourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StorySource>(
      columnValues: columnValues(StorySource.t.updateTable),
      where: where(StorySource.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StorySource.t),
      orderByList: orderByList?.call(StorySource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StorySource]s in the list and returns the deleted rows.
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
  Future<List<StorySource>> delete(
    _is.DatabaseSession session,
    List<StorySource> rows, {
    _is.OrderByBuilder<StorySourceTable>? orderBy,
    _is.OrderByListBuilder<StorySourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StorySource>(
      rows,
      orderBy: orderBy?.call(StorySource.t),
      orderByList: orderByList?.call(StorySource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StorySource].
  Future<StorySource> deleteRow(
    _is.DatabaseSession session,
    StorySource row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StorySource>(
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
  Future<List<StorySource>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StorySourceTable> where,
    _is.OrderByBuilder<StorySourceTable>? orderBy,
    _is.OrderByListBuilder<StorySourceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StorySource>(
      where: where(StorySource.t),
      orderBy: orderBy?.call(StorySource.t),
      orderByList: orderByList?.call(StorySource.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StorySourceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StorySource>(
      where: where?.call(StorySource.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StorySource] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StorySourceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StorySource>(
      where: where(StorySource.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
