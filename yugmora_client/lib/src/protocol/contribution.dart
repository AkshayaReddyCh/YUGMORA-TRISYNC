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
import 'contribution_status.dart' as _isk14qc9;
import 'story_category.dart' as _igjb5au9;

/// A user-submitted draft or submission tied to an existing or proposed place.
abstract class Contribution
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue contributorUserId,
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
      contributorUserId: _isc.UuidValueJsonExtension.fromJson(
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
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

  _isc.UuidValue contributorUserId;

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

  /// Returns a shallow copy of this [Contribution]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Contribution copyWith({
    int? id,
    _isc.UuidValue? contributorUserId,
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
    DateTime? submittedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContributionImpl extends Contribution {
  _ContributionImpl({
    int? id,
    required _isc.UuidValue contributorUserId,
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
  @_isc.useResult
  @override
  Contribution copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? contributorUserId,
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
    DateTime? submittedAt = const _isc.$UndefinedDateTime(),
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
      submittedAt: submittedAt is _isc.UndefinedSentinel
          ? this.submittedAt
          : submittedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
