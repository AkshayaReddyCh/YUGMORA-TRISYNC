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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'media_type.dart' as _irb89da8;
import 'upload_status.dart' as _i39bxglh;

/// Metadata for private or published media stored in Serverpod Cloud Storage.
abstract class MediaAsset
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue ownerUserId,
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
      ownerUserId: _isc.UuidValueJsonExtension.fromJson(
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue ownerUserId;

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

  /// Returns a shallow copy of this [MediaAsset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MediaAsset copyWith({
    int? id,
    _isc.UuidValue? ownerUserId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MediaAssetImpl extends MediaAsset {
  _MediaAssetImpl({
    int? id,
    required _isc.UuidValue ownerUserId,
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
  @_isc.useResult
  @override
  MediaAsset copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerUserId,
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
