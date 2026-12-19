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
import 'transcript_status.dart' as _iymakspx;

/// Raw STT output and separate contributor-reviewed transcript for an audio asset.
abstract class ContributionTranscript
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContributionTranscript._({
    this.id,
    required this.contributionId,
    required this.audioMediaAssetId,
    required this.languageCode,
    required this.provider,
    required this.status,
    this.rawTranscript,
    this.reviewedTranscript,
    this.detectedLanguageCode,
    this.providerRequestId,
    this.errorMessage,
    required this.createdAt,
    required this.updatedAt,
    this.reviewedAt,
  });

  factory ContributionTranscript({
    int? id,
    required int contributionId,
    required int audioMediaAssetId,
    required String languageCode,
    required String provider,
    required _iymakspx.TranscriptStatus status,
    String? rawTranscript,
    String? reviewedTranscript,
    String? detectedLanguageCode,
    String? providerRequestId,
    String? errorMessage,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? reviewedAt,
  }) = _ContributionTranscriptImpl;

  factory ContributionTranscript.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ContributionTranscript(
      id: jsonSerialization['id'] as int?,
      contributionId: jsonSerialization['contributionId'] as int,
      audioMediaAssetId: jsonSerialization['audioMediaAssetId'] as int,
      languageCode: jsonSerialization['languageCode'] as String,
      provider: jsonSerialization['provider'] as String,
      status: _iymakspx.TranscriptStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      rawTranscript: jsonSerialization['rawTranscript'] as String?,
      reviewedTranscript: jsonSerialization['reviewedTranscript'] as String?,
      detectedLanguageCode:
          jsonSerialization['detectedLanguageCode'] as String?,
      providerRequestId: jsonSerialization['providerRequestId'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reviewedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int contributionId;

  int audioMediaAssetId;

  String languageCode;

  String provider;

  _iymakspx.TranscriptStatus status;

  String? rawTranscript;

  String? reviewedTranscript;

  String? detectedLanguageCode;

  String? providerRequestId;

  String? errorMessage;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? reviewedAt;

  /// Returns a shallow copy of this [ContributionTranscript]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContributionTranscript copyWith({
    int? id,
    int? contributionId,
    int? audioMediaAssetId,
    String? languageCode,
    String? provider,
    _iymakspx.TranscriptStatus? status,
    String? rawTranscript,
    String? reviewedTranscript,
    String? detectedLanguageCode,
    String? providerRequestId,
    String? errorMessage,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContributionTranscript',
      if (id != null) 'id': id,
      'contributionId': contributionId,
      'audioMediaAssetId': audioMediaAssetId,
      'languageCode': languageCode,
      'provider': provider,
      'status': status.toJson(),
      if (rawTranscript != null) 'rawTranscript': rawTranscript,
      if (reviewedTranscript != null) 'reviewedTranscript': reviewedTranscript,
      if (detectedLanguageCode != null)
        'detectedLanguageCode': detectedLanguageCode,
      if (providerRequestId != null) 'providerRequestId': providerRequestId,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContributionTranscript',
      if (id != null) 'id': id,
      'contributionId': contributionId,
      'audioMediaAssetId': audioMediaAssetId,
      'languageCode': languageCode,
      'provider': provider,
      'status': status.toJson(),
      if (rawTranscript != null) 'rawTranscript': rawTranscript,
      if (reviewedTranscript != null) 'reviewedTranscript': reviewedTranscript,
      if (detectedLanguageCode != null)
        'detectedLanguageCode': detectedLanguageCode,
      if (providerRequestId != null) 'providerRequestId': providerRequestId,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContributionTranscriptImpl extends ContributionTranscript {
  _ContributionTranscriptImpl({
    int? id,
    required int contributionId,
    required int audioMediaAssetId,
    required String languageCode,
    required String provider,
    required _iymakspx.TranscriptStatus status,
    String? rawTranscript,
    String? reviewedTranscript,
    String? detectedLanguageCode,
    String? providerRequestId,
    String? errorMessage,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? reviewedAt,
  }) : super._(
         id: id,
         contributionId: contributionId,
         audioMediaAssetId: audioMediaAssetId,
         languageCode: languageCode,
         provider: provider,
         status: status,
         rawTranscript: rawTranscript,
         reviewedTranscript: reviewedTranscript,
         detectedLanguageCode: detectedLanguageCode,
         providerRequestId: providerRequestId,
         errorMessage: errorMessage,
         createdAt: createdAt,
         updatedAt: updatedAt,
         reviewedAt: reviewedAt,
       );

  /// Returns a shallow copy of this [ContributionTranscript]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContributionTranscript copyWith({
    Object? id = _Undefined,
    int? contributionId,
    int? audioMediaAssetId,
    String? languageCode,
    String? provider,
    _iymakspx.TranscriptStatus? status,
    Object? rawTranscript = _Undefined,
    Object? reviewedTranscript = _Undefined,
    Object? detectedLanguageCode = _Undefined,
    Object? providerRequestId = _Undefined,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ContributionTranscript(
      id: id is int? ? id : this.id,
      contributionId: contributionId ?? this.contributionId,
      audioMediaAssetId: audioMediaAssetId ?? this.audioMediaAssetId,
      languageCode: languageCode ?? this.languageCode,
      provider: provider ?? this.provider,
      status: status ?? this.status,
      rawTranscript: rawTranscript is String?
          ? rawTranscript
          : this.rawTranscript,
      reviewedTranscript: reviewedTranscript is String?
          ? reviewedTranscript
          : this.reviewedTranscript,
      detectedLanguageCode: detectedLanguageCode is String?
          ? detectedLanguageCode
          : this.detectedLanguageCode,
      providerRequestId: providerRequestId is String?
          ? providerRequestId
          : this.providerRequestId,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      reviewedAt: reviewedAt is _isc.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
    );
  }
}
