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
import 'evidence_source_type.dart' as _ih7exmaf;

/// Published provenance record linking a Story to its supporting ContributionEvidence.
abstract class StorySource
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [StorySource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
