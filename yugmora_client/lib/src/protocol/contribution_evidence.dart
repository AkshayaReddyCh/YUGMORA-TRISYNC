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

/// Supporting source or evidence record attached to a contribution.
abstract class ContributionEvidence
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [ContributionEvidence]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
