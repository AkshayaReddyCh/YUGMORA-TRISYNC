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
import 'story_category.dart' as _igjb5au9;

/// A user-submitted draft or submission tied to an existing or proposed place.
abstract class Contribution
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Contribution._({
    this.id,
    required this.contributorUserId,
    this.placeId,
    this.proposedPlaceName,
    this.proposedLatitude,
    this.proposedLongitude,
    this.proposedAddress,
    required this.title,
    required this.originalContent,
    required this.originalLanguage,
    required this.proposedCategory,
    required this.status,
    this.publishedStoryId,
    required this.version,
    this.submittedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Contribution({
    int? id,
    required _is.UuidValue contributorUserId,
    int? placeId,
    String? proposedPlaceName,
    double? proposedLatitude,
    double? proposedLongitude,
    String? proposedAddress,
    required String title,
    required String originalContent,
    required String originalLanguage,
    required _igjb5au9.StoryCategory proposedCategory,
    required _isk14qc9.ContributionStatus status,
    int? publishedStoryId,
    required int version,
    DateTime? submittedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ContributionImpl;

  factory Contribution.fromJson(Map<String, dynamic> jsonSerialization) {
    return Contribution(
      id: jsonSerialization['id'] as int?,
      contributorUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['contributorUserId'],
      ),
      placeId: jsonSerialization['placeId'] as int?,
      proposedPlaceName: jsonSerialization['proposedPlaceName'] as String?,
      proposedLatitude: (jsonSerialization['proposedLatitude'] as num?)
          ?.toDouble(),
      proposedLongitude: (jsonSerialization['proposedLongitude'] as num?)
          ?.toDouble(),
      proposedAddress: jsonSerialization['proposedAddress'] as String?,
      title: jsonSerialization['title'] as String,
      originalContent: jsonSerialization['originalContent'] as String,
      originalLanguage: jsonSerialization['originalLanguage'] as String,
      proposedCategory: _igjb5au9.StoryCategory.fromJson(
        (jsonSerialization['proposedCategory'] as String),
      ),
      status: _isk14qc9.ContributionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      publishedStoryId: jsonSerialization['publishedStoryId'] as int?,
      version: jsonSerialization['version'] as int,
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = ContributionTable();

  static const db = ContributionRepository._();

  @override
  int? id;

  _is.UuidValue contributorUserId;

  int? placeId;

  String? proposedPlaceName;

  double? proposedLatitude;

  double? proposedLongitude;

  String? proposedAddress;

  String title;

  String originalContent;

  String originalLanguage;

  _igjb5au9.StoryCategory proposedCategory;

  _isk14qc9.ContributionStatus status;

  int? publishedStoryId;

  int version;

  DateTime? submittedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Contribution]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Contribution copyWith({
    int? id,
    _is.UuidValue? contributorUserId,
    int? placeId,
    String? proposedPlaceName,
    double? proposedLatitude,
    double? proposedLongitude,
    String? proposedAddress,
    String? title,
    String? originalContent,
    String? originalLanguage,
    _igjb5au9.StoryCategory? proposedCategory,
    _isk14qc9.ContributionStatus? status,
    int? publishedStoryId,
    int? version,
    DateTime? submittedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Contribution',
      if (id != null) 'id': id,
      'contributorUserId': contributorUserId.toJson(),
      if (placeId != null) 'placeId': placeId,
      if (proposedPlaceName != null) 'proposedPlaceName': proposedPlaceName,
      if (proposedLatitude != null) 'proposedLatitude': proposedLatitude,
      if (proposedLongitude != null) 'proposedLongitude': proposedLongitude,
      if (proposedAddress != null) 'proposedAddress': proposedAddress,
      'title': title,
      'originalContent': originalContent,
      'originalLanguage': originalLanguage,
      'proposedCategory': proposedCategory.toJson(),
      'status': status.toJson(),
      if (publishedStoryId != null) 'publishedStoryId': publishedStoryId,
      'version': version,
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Contribution',
      if (id != null) 'id': id,
      'contributorUserId': contributorUserId.toJson(),
      if (placeId != null) 'placeId': placeId,
      if (proposedPlaceName != null) 'proposedPlaceName': proposedPlaceName,
      if (proposedLatitude != null) 'proposedLatitude': proposedLatitude,
      if (proposedLongitude != null) 'proposedLongitude': proposedLongitude,
      if (proposedAddress != null) 'proposedAddress': proposedAddress,
      'title': title,
      'originalContent': originalContent,
      'originalLanguage': originalLanguage,
      'proposedCategory': proposedCategory.toJson(),
      'status': status.toJson(),
      if (publishedStoryId != null) 'publishedStoryId': publishedStoryId,
      'version': version,
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ContributionInclude include() {
    return ContributionInclude._();
  }

  static ContributionIncludeList includeList({
    _is.WhereExpressionBuilder<ContributionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionTable>? orderBy,
    _is.OrderByListBuilder<ContributionTable>? orderByList,
    ContributionInclude? include,
  }) {
    return ContributionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Contribution.t),
      orderByList: orderByList?.call(Contribution.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContributionImpl extends Contribution {
  _ContributionImpl({
    int? id,
    required _is.UuidValue contributorUserId,
    int? placeId,
    String? proposedPlaceName,
    double? proposedLatitude,
    double? proposedLongitude,
    String? proposedAddress,
    required String title,
    required String originalContent,
    required String originalLanguage,
    required _igjb5au9.StoryCategory proposedCategory,
    required _isk14qc9.ContributionStatus status,
    int? publishedStoryId,
    required int version,
    DateTime? submittedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         contributorUserId: contributorUserId,
         placeId: placeId,
         proposedPlaceName: proposedPlaceName,
         proposedLatitude: proposedLatitude,
         proposedLongitude: proposedLongitude,
         proposedAddress: proposedAddress,
         title: title,
         originalContent: originalContent,
         originalLanguage: originalLanguage,
         proposedCategory: proposedCategory,
         status: status,
         publishedStoryId: publishedStoryId,
         version: version,
         submittedAt: submittedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Contribution]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Contribution copyWith({
    Object? id = _Undefined,
    _is.UuidValue? contributorUserId,
    Object? placeId = _Undefined,
    Object? proposedPlaceName = _Undefined,
    Object? proposedLatitude = _Undefined,
    Object? proposedLongitude = _Undefined,
    Object? proposedAddress = _Undefined,
    String? title,
    String? originalContent,
    String? originalLanguage,
    _igjb5au9.StoryCategory? proposedCategory,
    _isk14qc9.ContributionStatus? status,
    Object? publishedStoryId = _Undefined,
    int? version,
    DateTime? submittedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Contribution(
      id: id is int? ? id : this.id,
      contributorUserId: contributorUserId ?? this.contributorUserId,
      placeId: placeId is int? ? placeId : this.placeId,
      proposedPlaceName: proposedPlaceName is String?
          ? proposedPlaceName
          : this.proposedPlaceName,
      proposedLatitude: proposedLatitude is double?
          ? proposedLatitude
          : this.proposedLatitude,
      proposedLongitude: proposedLongitude is double?
          ? proposedLongitude
          : this.proposedLongitude,
      proposedAddress: proposedAddress is String?
          ? proposedAddress
          : this.proposedAddress,
      title: title ?? this.title,
      originalContent: originalContent ?? this.originalContent,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      proposedCategory: proposedCategory ?? this.proposedCategory,
      status: status ?? this.status,
      publishedStoryId: publishedStoryId is int?
          ? publishedStoryId
          : this.publishedStoryId,
      version: version ?? this.version,
      submittedAt: submittedAt is _is.UndefinedSentinel
          ? this.submittedAt
          : submittedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ContributionUpdateTable extends _is.UpdateTable<ContributionTable> {
  ContributionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> contributorUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.contributorUserId,
    value,
  );

  _is.ColumnValue<int, int> placeId(int? value) => _is.ColumnValue(
    table.placeId,
    value,
  );

  _is.ColumnValue<String, String> proposedPlaceName(String? value) =>
      _is.ColumnValue(
        table.proposedPlaceName,
        value,
      );

  _is.ColumnValue<double, double> proposedLatitude(double? value) =>
      _is.ColumnValue(
        table.proposedLatitude,
        value,
      );

  _is.ColumnValue<double, double> proposedLongitude(double? value) =>
      _is.ColumnValue(
        table.proposedLongitude,
        value,
      );

  _is.ColumnValue<String, String> proposedAddress(String? value) =>
      _is.ColumnValue(
        table.proposedAddress,
        value,
      );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> originalContent(String value) =>
      _is.ColumnValue(
        table.originalContent,
        value,
      );

  _is.ColumnValue<String, String> originalLanguage(String value) =>
      _is.ColumnValue(
        table.originalLanguage,
        value,
      );

  _is.ColumnValue<_igjb5au9.StoryCategory, _igjb5au9.StoryCategory>
  proposedCategory(_igjb5au9.StoryCategory value) => _is.ColumnValue(
    table.proposedCategory,
    value,
  );

  _is.ColumnValue<_isk14qc9.ContributionStatus, _isk14qc9.ContributionStatus>
  status(_isk14qc9.ContributionStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> publishedStoryId(int? value) => _is.ColumnValue(
    table.publishedStoryId,
    value,
  );

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime? value) =>
      _is.ColumnValue(
        table.submittedAt,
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

class ContributionTable extends _is.Table<int?> {
  ContributionTable({super.tableRelation}) : super(tableName: 'contributions') {
    updateTable = ContributionUpdateTable(this);
    contributorUserId = _is.ColumnUuid(
      'contributorUserId',
      this,
    );
    placeId = _is.ColumnInt(
      'placeId',
      this,
    );
    proposedPlaceName = _is.ColumnString(
      'proposedPlaceName',
      this,
    );
    proposedLatitude = _is.ColumnDouble(
      'proposedLatitude',
      this,
    );
    proposedLongitude = _is.ColumnDouble(
      'proposedLongitude',
      this,
    );
    proposedAddress = _is.ColumnString(
      'proposedAddress',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    originalContent = _is.ColumnString(
      'originalContent',
      this,
    );
    originalLanguage = _is.ColumnString(
      'originalLanguage',
      this,
    );
    proposedCategory = _is.ColumnEnum(
      'proposedCategory',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    publishedStoryId = _is.ColumnInt(
      'publishedStoryId',
      this,
    );
    version = _is.ColumnInt(
      'version',
      this,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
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

  late final ContributionUpdateTable updateTable;

  late final _is.ColumnUuid contributorUserId;

  late final _is.ColumnInt placeId;

  late final _is.ColumnString proposedPlaceName;

  late final _is.ColumnDouble proposedLatitude;

  late final _is.ColumnDouble proposedLongitude;

  late final _is.ColumnString proposedAddress;

  late final _is.ColumnString title;

  late final _is.ColumnString originalContent;

  late final _is.ColumnString originalLanguage;

  late final _is.ColumnEnum<_igjb5au9.StoryCategory> proposedCategory;

  late final _is.ColumnEnum<_isk14qc9.ContributionStatus> status;

  late final _is.ColumnInt publishedStoryId;

  late final _is.ColumnInt version;

  late final _is.ColumnDateTime submittedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    contributorUserId,
    placeId,
    proposedPlaceName,
    proposedLatitude,
    proposedLongitude,
    proposedAddress,
    title,
    originalContent,
    originalLanguage,
    proposedCategory,
    status,
    publishedStoryId,
    version,
    submittedAt,
    createdAt,
    updatedAt,
  ];
}

class ContributionInclude extends _is.IncludeObject {
  ContributionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Contribution.t;
}

class ContributionIncludeList extends _is.IncludeList {
  ContributionIncludeList._({
    _is.WhereExpressionBuilder<ContributionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Contribution.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Contribution.t;
}

class ContributionRepository {
  const ContributionRepository._();

  /// Returns a list of [Contribution]s matching the given query parameters.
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
  Future<List<Contribution>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionTable>? orderBy,
    _is.OrderByListBuilder<ContributionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Contribution>(
      where: where?.call(Contribution.t),
      orderBy: orderBy?.call(Contribution.t),
      orderByList: orderByList?.call(Contribution.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Contribution]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Contribution.t`.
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
  _ida.Stream<List<Contribution>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionTable>? orderBy,
    _is.OrderByListBuilder<ContributionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Contribution>(
      where: where?.call(Contribution.t),
      orderBy: orderBy?.call(Contribution.t),
      orderByList: orderByList?.call(Contribution.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Contribution] matching the given query parameters.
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
  Future<Contribution?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionTable>? where,
    int? offset,
    _is.OrderByBuilder<ContributionTable>? orderBy,
    _is.OrderByListBuilder<ContributionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Contribution>(
      where: where?.call(Contribution.t),
      orderBy: orderBy?.call(Contribution.t),
      orderByList: orderByList?.call(Contribution.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Contribution] by its [id] or null if no such row exists.
  Future<Contribution?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Contribution>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Contribution]s in the list and returns the inserted rows.
  ///
  /// The returned [Contribution]s will have their `id` fields set.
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
  Future<List<Contribution>> insert(
    _is.DatabaseSession session,
    List<Contribution> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Contribution>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Contribution] and returns the inserted row.
  ///
  /// The returned [Contribution] will have its `id` field set.
  Future<Contribution> insertRow(
    _is.DatabaseSession session,
    Contribution row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Contribution>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Contribution]s in the list and returns the resulting rows.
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
  /// The returned [Contribution]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Contribution>> upsert(
    _is.DatabaseSession session,
    List<Contribution> rows, {
    required _is.ColumnSelections<ContributionTable> conflictColumns,
    _is.ColumnSelections<ContributionTable>? updateColumns,
    _is.WhereExpressionBuilder<ContributionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Contribution>(
      rows,
      conflictColumns: conflictColumns(Contribution.t),
      updateColumns: updateColumns?.call(Contribution.t),
      updateWhere: updateWhere?.call(Contribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Contribution] and returns the resulting row.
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
  /// The returned [Contribution] will have its `id` field set.
  Future<Contribution?> upsertRow(
    _is.DatabaseSession session,
    Contribution row, {
    required _is.ColumnSelections<ContributionTable> conflictColumns,
    _is.ColumnSelections<ContributionTable>? updateColumns,
    _is.WhereExpressionBuilder<ContributionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Contribution>(
      row,
      conflictColumns: conflictColumns(Contribution.t),
      updateColumns: updateColumns?.call(Contribution.t),
      updateWhere: updateWhere?.call(Contribution.t),
      transaction: transaction,
    );
  }

  /// Updates all [Contribution]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Contribution>> update(
    _is.DatabaseSession session,
    List<Contribution> rows, {
    _is.ColumnSelections<ContributionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Contribution>(
      rows,
      columns: columns?.call(Contribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Contribution]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Contribution> updateRow(
    _is.DatabaseSession session,
    Contribution row, {
    _is.ColumnSelections<ContributionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Contribution>(
      row,
      columns: columns?.call(Contribution.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Contribution] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Contribution?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ContributionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Contribution>(
      id,
      columnValues: columnValues(Contribution.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Contribution]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Contribution>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ContributionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ContributionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ContributionTable>? orderBy,
    _is.OrderByListBuilder<ContributionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Contribution>(
      columnValues: columnValues(Contribution.t.updateTable),
      where: where(Contribution.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Contribution.t),
      orderByList: orderByList?.call(Contribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Contribution]s in the list and returns the deleted rows.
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
  Future<List<Contribution>> delete(
    _is.DatabaseSession session,
    List<Contribution> rows, {
    _is.OrderByBuilder<ContributionTable>? orderBy,
    _is.OrderByListBuilder<ContributionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Contribution>(
      rows,
      orderBy: orderBy?.call(Contribution.t),
      orderByList: orderByList?.call(Contribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Contribution].
  Future<Contribution> deleteRow(
    _is.DatabaseSession session,
    Contribution row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Contribution>(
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
  Future<List<Contribution>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ContributionTable> where,
    _is.OrderByBuilder<ContributionTable>? orderBy,
    _is.OrderByListBuilder<ContributionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Contribution>(
      where: where(Contribution.t),
      orderBy: orderBy?.call(Contribution.t),
      orderByList: orderByList?.call(Contribution.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ContributionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Contribution>(
      where: where?.call(Contribution.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Contribution] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ContributionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Contribution>(
      where: where(Contribution.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
