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

/// Supporting source or evidence record attached to a contribution.
abstract class ContributionEvidence
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ContributionEvidence._({
    this.id,
    required this.contributionId,
    required this.sourceType,
    required this.title,
    this.url,
    this.authorOrPublisher,
    this.excerpt,
    this.licenseNote,
    this.mediaAssetId,
    required this.createdAt,
  });

  factory ContributionEvidence({
    int? id,
    required int contributionId,
    required _ih7exmaf.EvidenceSourceType sourceType,
    required String title,
    String? url,
    String? authorOrPublisher,
    String? excerpt,
    String? licenseNote,
    int? mediaAssetId,
    required DateTime createdAt,
  }) = _ContributionEvidenceImpl;

  factory ContributionEvidence.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ContributionEvidence(
      id: jsonSerialization['id'] as int?,
      contributionId: jsonSerialization['contributionId'] as int,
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

  static final t = ContributionEvidenceTable();

  static const db = ContributionEvidenceRepository._();

  @override
  int? id;

  int contributionId;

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

  /// Returns a shallow copy of this [ContributionEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ContributionEvidence copyWith({
    int? id,
    int? contributionId,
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
      '__className__': 'ContributionEvidence',
      if (id != null) 'id': id,
      'contributionId': contributionId,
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
      '__className__': 'ContributionEvidence',
      if (id != null) 'id': id,
      'contributionId': contributionId,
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

  static ContributionEvidenceInclude include() {
    return ContributionEvidenceInclude._();
  }

  static ContributionEvidenceIncludeList includeList({
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionEvidenceTable>? orderBy,
    _is.OrderByListBuilder<ContributionEvidenceTable>? orderByList,
    ContributionEvidenceInclude? include,
  }) {
    return ContributionEvidenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ContributionEvidence.t),
      orderByList: orderByList?.call(ContributionEvidence.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContributionEvidenceImpl extends ContributionEvidence {
  _ContributionEvidenceImpl({
    int? id,
    required int contributionId,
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
         contributionId: contributionId,
         sourceType: sourceType,
         title: title,
         url: url,
         authorOrPublisher: authorOrPublisher,
         excerpt: excerpt,
         licenseNote: licenseNote,
         mediaAssetId: mediaAssetId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ContributionEvidence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ContributionEvidence copyWith({
    Object? id = _Undefined,
    int? contributionId,
    _ih7exmaf.EvidenceSourceType? sourceType,
    String? title,
    Object? url = _Undefined,
    Object? authorOrPublisher = _Undefined,
    Object? excerpt = _Undefined,
    Object? licenseNote = _Undefined,
    Object? mediaAssetId = _Undefined,
    DateTime? createdAt,
  }) {
    return ContributionEvidence(
      id: id is int? ? id : this.id,
      contributionId: contributionId ?? this.contributionId,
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

class ContributionEvidenceUpdateTable
    extends _is.UpdateTable<ContributionEvidenceTable> {
  ContributionEvidenceUpdateTable(super.table);

  _is.ColumnValue<int, int> contributionId(int value) => _is.ColumnValue(
    table.contributionId,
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

class ContributionEvidenceTable extends _is.Table<int?> {
  ContributionEvidenceTable({super.tableRelation})
    : super(tableName: 'contribution_evidence') {
    updateTable = ContributionEvidenceUpdateTable(this);
    contributionId = _is.ColumnInt(
      'contributionId',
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

  late final ContributionEvidenceUpdateTable updateTable;

  late final _is.ColumnInt contributionId;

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
    contributionId,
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

class ContributionEvidenceInclude extends _is.IncludeObject {
  ContributionEvidenceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ContributionEvidence.t;
}

class ContributionEvidenceIncludeList extends _is.IncludeList {
  ContributionEvidenceIncludeList._({
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ContributionEvidence.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ContributionEvidence.t;
}

class ContributionEvidenceRepository {
  const ContributionEvidenceRepository._();

  /// Returns a list of [ContributionEvidence]s matching the given query parameters.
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
  Future<List<ContributionEvidence>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionEvidenceTable>? orderBy,
    _is.OrderByListBuilder<ContributionEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ContributionEvidence>(
      where: where?.call(ContributionEvidence.t),
      orderBy: orderBy?.call(ContributionEvidence.t),
      orderByList: orderByList?.call(ContributionEvidence.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ContributionEvidence]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ContributionEvidence.t`.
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
  _ida.Stream<List<ContributionEvidence>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionEvidenceTable>? orderBy,
    _is.OrderByListBuilder<ContributionEvidenceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ContributionEvidence>(
      where: where?.call(ContributionEvidence.t),
      orderBy: orderBy?.call(ContributionEvidence.t),
      orderByList: orderByList?.call(ContributionEvidence.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ContributionEvidence] matching the given query parameters.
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
  Future<ContributionEvidence?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? where,
    int? offset,
    _is.OrderByBuilder<ContributionEvidenceTable>? orderBy,
    _is.OrderByListBuilder<ContributionEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ContributionEvidence>(
      where: where?.call(ContributionEvidence.t),
      orderBy: orderBy?.call(ContributionEvidence.t),
      orderByList: orderByList?.call(ContributionEvidence.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ContributionEvidence] by its [id] or null if no such row exists.
  Future<ContributionEvidence?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ContributionEvidence>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ContributionEvidence]s in the list and returns the inserted rows.
  ///
  /// The returned [ContributionEvidence]s will have their `id` fields set.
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
  Future<List<ContributionEvidence>> insert(
    _is.DatabaseSession session,
    List<ContributionEvidence> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ContributionEvidence>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ContributionEvidence] and returns the inserted row.
  ///
  /// The returned [ContributionEvidence] will have its `id` field set.
  Future<ContributionEvidence> insertRow(
    _is.DatabaseSession session,
    ContributionEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ContributionEvidence>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ContributionEvidence]s in the list and returns the resulting rows.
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
  /// The returned [ContributionEvidence]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ContributionEvidence>> upsert(
    _is.DatabaseSession session,
    List<ContributionEvidence> rows, {
    required _is.ColumnSelections<ContributionEvidenceTable> conflictColumns,
    _is.ColumnSelections<ContributionEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ContributionEvidence>(
      rows,
      conflictColumns: conflictColumns(ContributionEvidence.t),
      updateColumns: updateColumns?.call(ContributionEvidence.t),
      updateWhere: updateWhere?.call(ContributionEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ContributionEvidence] and returns the resulting row.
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
  /// The returned [ContributionEvidence] will have its `id` field set.
  Future<ContributionEvidence?> upsertRow(
    _is.DatabaseSession session,
    ContributionEvidence row, {
    required _is.ColumnSelections<ContributionEvidenceTable> conflictColumns,
    _is.ColumnSelections<ContributionEvidenceTable>? updateColumns,
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ContributionEvidence>(
      row,
      conflictColumns: conflictColumns(ContributionEvidence.t),
      updateColumns: updateColumns?.call(ContributionEvidence.t),
      updateWhere: updateWhere?.call(ContributionEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates all [ContributionEvidence]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ContributionEvidence>> update(
    _is.DatabaseSession session,
    List<ContributionEvidence> rows, {
    _is.ColumnSelections<ContributionEvidenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ContributionEvidence>(
      rows,
      columns: columns?.call(ContributionEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ContributionEvidence]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ContributionEvidence> updateRow(
    _is.DatabaseSession session,
    ContributionEvidence row, {
    _is.ColumnSelections<ContributionEvidenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ContributionEvidence>(
      row,
      columns: columns?.call(ContributionEvidence.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ContributionEvidence] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ContributionEvidence?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ContributionEvidenceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ContributionEvidence>(
      id,
      columnValues: columnValues(ContributionEvidence.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ContributionEvidence]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ContributionEvidence>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ContributionEvidenceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ContributionEvidenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionEvidenceTable>? orderBy,
    _is.OrderByListBuilder<ContributionEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ContributionEvidence>(
      columnValues: columnValues(ContributionEvidence.t.updateTable),
      where: where(ContributionEvidence.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ContributionEvidence.t),
      orderByList: orderByList?.call(ContributionEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ContributionEvidence]s in the list and returns the deleted rows.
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
  Future<List<ContributionEvidence>> delete(
    _is.DatabaseSession session,
    List<ContributionEvidence> rows, {
    _is.OrderByBuilder<ContributionEvidenceTable>? orderBy,
    _is.OrderByListBuilder<ContributionEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ContributionEvidence>(
      rows,
      orderBy: orderBy?.call(ContributionEvidence.t),
      orderByList: orderByList?.call(ContributionEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ContributionEvidence].
  Future<ContributionEvidence> deleteRow(
    _is.DatabaseSession session,
    ContributionEvidence row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ContributionEvidence>(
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
  Future<List<ContributionEvidence>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ContributionEvidenceTable> where,
    _is.OrderByBuilder<ContributionEvidenceTable>? orderBy,
    _is.OrderByListBuilder<ContributionEvidenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ContributionEvidence>(
      where: where(ContributionEvidence.t),
      orderBy: orderBy?.call(ContributionEvidence.t),
      orderByList: orderByList?.call(ContributionEvidence.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionEvidenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ContributionEvidence>(
      where: where?.call(ContributionEvidence.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ContributionEvidence] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ContributionEvidenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ContributionEvidence>(
      where: where(ContributionEvidence.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
