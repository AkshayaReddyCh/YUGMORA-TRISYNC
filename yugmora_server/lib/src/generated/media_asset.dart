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
import 'media_type.dart' as _irb89da8;
import 'upload_status.dart' as _i39bxglh;

/// Metadata for private or published media stored in Serverpod Cloud Storage.
abstract class MediaAsset
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MediaAsset._({
    this.id,
    required this.ownerUserId,
    this.contributionId,
    this.storyId,
    required this.storageId,
    required this.storagePath,
    required this.mediaType,
    required this.originalFilename,
    required this.mimeType,
    required this.byteSize,
    this.durationSeconds,
    required this.uploadStatus,
    this.caption,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MediaAsset({
    int? id,
    required _is.UuidValue ownerUserId,
    int? contributionId,
    int? storyId,
    required String storageId,
    required String storagePath,
    required _irb89da8.MediaType mediaType,
    required String originalFilename,
    required String mimeType,
    required int byteSize,
    int? durationSeconds,
    required _i39bxglh.UploadStatus uploadStatus,
    String? caption,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MediaAssetImpl;

  factory MediaAsset.fromJson(Map<String, dynamic> jsonSerialization) {
    return MediaAsset(
      id: jsonSerialization['id'] as int?,
      ownerUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerUserId'],
      ),
      contributionId: jsonSerialization['contributionId'] as int?,
      storyId: jsonSerialization['storyId'] as int?,
      storageId: jsonSerialization['storageId'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      mediaType: _irb89da8.MediaType.fromJson(
        (jsonSerialization['mediaType'] as String),
      ),
      originalFilename: jsonSerialization['originalFilename'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      byteSize: jsonSerialization['byteSize'] as int,
      durationSeconds: jsonSerialization['durationSeconds'] as int?,
      uploadStatus: _i39bxglh.UploadStatus.fromJson(
        (jsonSerialization['uploadStatus'] as String),
      ),
      caption: jsonSerialization['caption'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = MediaAssetTable();

  static const db = MediaAssetRepository._();

  @override
  int? id;

  _is.UuidValue ownerUserId;

  int? contributionId;

  int? storyId;

  String storageId;

  String storagePath;

  _irb89da8.MediaType mediaType;

  String originalFilename;

  String mimeType;

  int byteSize;

  int? durationSeconds;

  _i39bxglh.UploadStatus uploadStatus;

  String? caption;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MediaAsset]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MediaAsset copyWith({
    int? id,
    _is.UuidValue? ownerUserId,
    int? contributionId,
    int? storyId,
    String? storageId,
    String? storagePath,
    _irb89da8.MediaType? mediaType,
    String? originalFilename,
    String? mimeType,
    int? byteSize,
    int? durationSeconds,
    _i39bxglh.UploadStatus? uploadStatus,
    String? caption,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MediaAsset',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId.toJson(),
      if (contributionId != null) 'contributionId': contributionId,
      if (storyId != null) 'storyId': storyId,
      'storageId': storageId,
      'storagePath': storagePath,
      'mediaType': mediaType.toJson(),
      'originalFilename': originalFilename,
      'mimeType': mimeType,
      'byteSize': byteSize,
      if (durationSeconds != null) 'durationSeconds': durationSeconds,
      'uploadStatus': uploadStatus.toJson(),
      if (caption != null) 'caption': caption,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MediaAsset',
      if (id != null) 'id': id,
      'ownerUserId': ownerUserId.toJson(),
      if (contributionId != null) 'contributionId': contributionId,
      if (storyId != null) 'storyId': storyId,
      'storageId': storageId,
      'storagePath': storagePath,
      'mediaType': mediaType.toJson(),
      'originalFilename': originalFilename,
      'mimeType': mimeType,
      'byteSize': byteSize,
      if (durationSeconds != null) 'durationSeconds': durationSeconds,
      'uploadStatus': uploadStatus.toJson(),
      if (caption != null) 'caption': caption,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static MediaAssetInclude include() {
    return MediaAssetInclude._();
  }

  static MediaAssetIncludeList includeList({
    _is.WhereExpressionBuilder<MediaAssetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MediaAssetTable>? orderBy,
    _is.OrderByListBuilder<MediaAssetTable>? orderByList,
    MediaAssetInclude? include,
  }) {
    return MediaAssetIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MediaAsset.t),
      orderByList: orderByList?.call(MediaAsset.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MediaAssetImpl extends MediaAsset {
  _MediaAssetImpl({
    int? id,
    required _is.UuidValue ownerUserId,
    int? contributionId,
    int? storyId,
    required String storageId,
    required String storagePath,
    required _irb89da8.MediaType mediaType,
    required String originalFilename,
    required String mimeType,
    required int byteSize,
    int? durationSeconds,
    required _i39bxglh.UploadStatus uploadStatus,
    String? caption,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerUserId: ownerUserId,
         contributionId: contributionId,
         storyId: storyId,
         storageId: storageId,
         storagePath: storagePath,
         mediaType: mediaType,
         originalFilename: originalFilename,
         mimeType: mimeType,
         byteSize: byteSize,
         durationSeconds: durationSeconds,
         uploadStatus: uploadStatus,
         caption: caption,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MediaAsset]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MediaAsset copyWith({
    Object? id = _Undefined,
    _is.UuidValue? ownerUserId,
    Object? contributionId = _Undefined,
    Object? storyId = _Undefined,
    String? storageId,
    String? storagePath,
    _irb89da8.MediaType? mediaType,
    String? originalFilename,
    String? mimeType,
    int? byteSize,
    Object? durationSeconds = _Undefined,
    _i39bxglh.UploadStatus? uploadStatus,
    Object? caption = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MediaAsset(
      id: id is int? ? id : this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      contributionId: contributionId is int?
          ? contributionId
          : this.contributionId,
      storyId: storyId is int? ? storyId : this.storyId,
      storageId: storageId ?? this.storageId,
      storagePath: storagePath ?? this.storagePath,
      mediaType: mediaType ?? this.mediaType,
      originalFilename: originalFilename ?? this.originalFilename,
      mimeType: mimeType ?? this.mimeType,
      byteSize: byteSize ?? this.byteSize,
      durationSeconds: durationSeconds is int?
          ? durationSeconds
          : this.durationSeconds,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      caption: caption is String? ? caption : this.caption,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class MediaAssetUpdateTable extends _is.UpdateTable<MediaAssetTable> {
  MediaAssetUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> ownerUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.ownerUserId,
    value,
  );

  _is.ColumnValue<int, int> contributionId(int? value) => _is.ColumnValue(
    table.contributionId,
    value,
  );

  _is.ColumnValue<int, int> storyId(int? value) => _is.ColumnValue(
    table.storyId,
    value,
  );

  _is.ColumnValue<String, String> storageId(String value) => _is.ColumnValue(
    table.storageId,
    value,
  );

  _is.ColumnValue<String, String> storagePath(String value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<_irb89da8.MediaType, _irb89da8.MediaType> mediaType(
    _irb89da8.MediaType value,
  ) => _is.ColumnValue(
    table.mediaType,
    value,
  );

  _is.ColumnValue<String, String> originalFilename(String value) =>
      _is.ColumnValue(
        table.originalFilename,
        value,
      );

  _is.ColumnValue<String, String> mimeType(String value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> byteSize(int value) => _is.ColumnValue(
    table.byteSize,
    value,
  );

  _is.ColumnValue<int, int> durationSeconds(int? value) => _is.ColumnValue(
    table.durationSeconds,
    value,
  );

  _is.ColumnValue<_i39bxglh.UploadStatus, _i39bxglh.UploadStatus> uploadStatus(
    _i39bxglh.UploadStatus value,
  ) => _is.ColumnValue(
    table.uploadStatus,
    value,
  );

  _is.ColumnValue<String, String> caption(String? value) => _is.ColumnValue(
    table.caption,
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

class MediaAssetTable extends _is.Table<int?> {
  MediaAssetTable({super.tableRelation}) : super(tableName: 'media_assets') {
    updateTable = MediaAssetUpdateTable(this);
    ownerUserId = _is.ColumnUuid(
      'ownerUserId',
      this,
    );
    contributionId = _is.ColumnInt(
      'contributionId',
      this,
    );
    storyId = _is.ColumnInt(
      'storyId',
      this,
    );
    storageId = _is.ColumnString(
      'storageId',
      this,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    mediaType = _is.ColumnEnum(
      'mediaType',
      this,
      _is.EnumSerialization.byName,
    );
    originalFilename = _is.ColumnString(
      'originalFilename',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    byteSize = _is.ColumnInt(
      'byteSize',
      this,
    );
    durationSeconds = _is.ColumnInt(
      'durationSeconds',
      this,
    );
    uploadStatus = _is.ColumnEnum(
      'uploadStatus',
      this,
      _is.EnumSerialization.byName,
    );
    caption = _is.ColumnString(
      'caption',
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

  late final MediaAssetUpdateTable updateTable;

  late final _is.ColumnUuid ownerUserId;

  late final _is.ColumnInt contributionId;

  late final _is.ColumnInt storyId;

  late final _is.ColumnString storageId;

  late final _is.ColumnString storagePath;

  late final _is.ColumnEnum<_irb89da8.MediaType> mediaType;

  late final _is.ColumnString originalFilename;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt byteSize;

  late final _is.ColumnInt durationSeconds;

  late final _is.ColumnEnum<_i39bxglh.UploadStatus> uploadStatus;

  late final _is.ColumnString caption;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerUserId,
    contributionId,
    storyId,
    storageId,
    storagePath,
    mediaType,
    originalFilename,
    mimeType,
    byteSize,
    durationSeconds,
    uploadStatus,
    caption,
    createdAt,
    updatedAt,
  ];
}

class MediaAssetInclude extends _is.IncludeObject {
  MediaAssetInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MediaAsset.t;
}

class MediaAssetIncludeList extends _is.IncludeList {
  MediaAssetIncludeList._({
    _is.WhereExpressionBuilder<MediaAssetTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MediaAsset.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MediaAsset.t;
}

class MediaAssetRepository {
  const MediaAssetRepository._();

  /// Returns a list of [MediaAsset]s matching the given query parameters.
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
  Future<List<MediaAsset>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MediaAssetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MediaAssetTable>? orderBy,
    _is.OrderByListBuilder<MediaAssetTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MediaAsset>(
      where: where?.call(MediaAsset.t),
      orderBy: orderBy?.call(MediaAsset.t),
      orderByList: orderByList?.call(MediaAsset.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MediaAsset]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MediaAsset.t`.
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
  _ida.Stream<List<MediaAsset>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MediaAssetTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MediaAssetTable>? orderBy,
    _is.OrderByListBuilder<MediaAssetTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MediaAsset>(
      where: where?.call(MediaAsset.t),
      orderBy: orderBy?.call(MediaAsset.t),
      orderByList: orderByList?.call(MediaAsset.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MediaAsset] matching the given query parameters.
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
  Future<MediaAsset?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MediaAssetTable>? where,
    int? offset,
    _is.OrderByBuilder<MediaAssetTable>? orderBy,
    _is.OrderByListBuilder<MediaAssetTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MediaAsset>(
      where: where?.call(MediaAsset.t),
      orderBy: orderBy?.call(MediaAsset.t),
      orderByList: orderByList?.call(MediaAsset.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MediaAsset] by its [id] or null if no such row exists.
  Future<MediaAsset?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MediaAsset>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MediaAsset]s in the list and returns the inserted rows.
  ///
  /// The returned [MediaAsset]s will have their `id` fields set.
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
  Future<List<MediaAsset>> insert(
    _is.DatabaseSession session,
    List<MediaAsset> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MediaAsset>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MediaAsset] and returns the inserted row.
  ///
  /// The returned [MediaAsset] will have its `id` field set.
  Future<MediaAsset> insertRow(
    _is.DatabaseSession session,
    MediaAsset row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MediaAsset>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MediaAsset]s in the list and returns the resulting rows.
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
  /// The returned [MediaAsset]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MediaAsset>> upsert(
    _is.DatabaseSession session,
    List<MediaAsset> rows, {
    required _is.ColumnSelections<MediaAssetTable> conflictColumns,
    _is.ColumnSelections<MediaAssetTable>? updateColumns,
    _is.WhereExpressionBuilder<MediaAssetTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MediaAsset>(
      rows,
      conflictColumns: conflictColumns(MediaAsset.t),
      updateColumns: updateColumns?.call(MediaAsset.t),
      updateWhere: updateWhere?.call(MediaAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MediaAsset] and returns the resulting row.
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
  /// The returned [MediaAsset] will have its `id` field set.
  Future<MediaAsset?> upsertRow(
    _is.DatabaseSession session,
    MediaAsset row, {
    required _is.ColumnSelections<MediaAssetTable> conflictColumns,
    _is.ColumnSelections<MediaAssetTable>? updateColumns,
    _is.WhereExpressionBuilder<MediaAssetTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MediaAsset>(
      row,
      conflictColumns: conflictColumns(MediaAsset.t),
      updateColumns: updateColumns?.call(MediaAsset.t),
      updateWhere: updateWhere?.call(MediaAsset.t),
      transaction: transaction,
    );
  }

  /// Updates all [MediaAsset]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MediaAsset>> update(
    _is.DatabaseSession session,
    List<MediaAsset> rows, {
    _is.ColumnSelections<MediaAssetTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MediaAsset>(
      rows,
      columns: columns?.call(MediaAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MediaAsset]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MediaAsset> updateRow(
    _is.DatabaseSession session,
    MediaAsset row, {
    _is.ColumnSelections<MediaAssetTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MediaAsset>(
      row,
      columns: columns?.call(MediaAsset.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MediaAsset] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MediaAsset?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MediaAssetUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MediaAsset>(
      id,
      columnValues: columnValues(MediaAsset.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MediaAsset]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MediaAsset>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MediaAssetUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MediaAssetTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MediaAssetTable>? orderBy,
    _is.OrderByListBuilder<MediaAssetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MediaAsset>(
      columnValues: columnValues(MediaAsset.t.updateTable),
      where: where(MediaAsset.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MediaAsset.t),
      orderByList: orderByList?.call(MediaAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MediaAsset]s in the list and returns the deleted rows.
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
  Future<List<MediaAsset>> delete(
    _is.DatabaseSession session,
    List<MediaAsset> rows, {
    _is.OrderByBuilder<MediaAssetTable>? orderBy,
    _is.OrderByListBuilder<MediaAssetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MediaAsset>(
      rows,
      orderBy: orderBy?.call(MediaAsset.t),
      orderByList: orderByList?.call(MediaAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MediaAsset].
  Future<MediaAsset> deleteRow(
    _is.DatabaseSession session,
    MediaAsset row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MediaAsset>(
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
  Future<List<MediaAsset>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MediaAssetTable> where,
    _is.OrderByBuilder<MediaAssetTable>? orderBy,
    _is.OrderByListBuilder<MediaAssetTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MediaAsset>(
      where: where(MediaAsset.t),
      orderBy: orderBy?.call(MediaAsset.t),
      orderByList: orderByList?.call(MediaAsset.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MediaAssetTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MediaAsset>(
      where: where?.call(MediaAsset.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MediaAsset] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MediaAssetTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MediaAsset>(
      where: where(MediaAsset.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
