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

/// Wikimedia article summary with attribution and license metadata (external reference only).
abstract class WikimediaArticleSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WikimediaArticleSummary._({
    required this.title,
    required this.languageCode,
    this.description,
    required this.extract,
    required this.sourceUrl,
    this.thumbnailUrl,
    required this.attribution,
    required this.licenseName,
    required this.licenseUrl,
    required this.isExternalReferenceOnly,
  });

  factory WikimediaArticleSummary({
    required String title,
    required String languageCode,
    String? description,
    required String extract,
    required String sourceUrl,
    String? thumbnailUrl,
    required String attribution,
    required String licenseName,
    required String licenseUrl,
    required bool isExternalReferenceOnly,
  }) = _WikimediaArticleSummaryImpl;

  factory WikimediaArticleSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return WikimediaArticleSummary(
      title: jsonSerialization['title'] as String,
      languageCode: jsonSerialization['languageCode'] as String,
      description: jsonSerialization['description'] as String?,
      extract: jsonSerialization['extract'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      thumbnailUrl: jsonSerialization['thumbnailUrl'] as String?,
      attribution: jsonSerialization['attribution'] as String,
      licenseName: jsonSerialization['licenseName'] as String,
      licenseUrl: jsonSerialization['licenseUrl'] as String,
      isExternalReferenceOnly: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isExternalReferenceOnly'],
      ),
    );
  }

  String title;

  String languageCode;

  String? description;

  String extract;

  String sourceUrl;

  String? thumbnailUrl;

  String attribution;

  String licenseName;

  String licenseUrl;

  bool isExternalReferenceOnly;

  /// Returns a shallow copy of this [WikimediaArticleSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WikimediaArticleSummary copyWith({
    String? title,
    String? languageCode,
    String? description,
    String? extract,
    String? sourceUrl,
    String? thumbnailUrl,
    String? attribution,
    String? licenseName,
    String? licenseUrl,
    bool? isExternalReferenceOnly,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WikimediaArticleSummary',
      'title': title,
      'languageCode': languageCode,
      if (description != null) 'description': description,
      'extract': extract,
      'sourceUrl': sourceUrl,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      'attribution': attribution,
      'licenseName': licenseName,
      'licenseUrl': licenseUrl,
      'isExternalReferenceOnly': isExternalReferenceOnly,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WikimediaArticleSummary',
      'title': title,
      'languageCode': languageCode,
      if (description != null) 'description': description,
      'extract': extract,
      'sourceUrl': sourceUrl,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      'attribution': attribution,
      'licenseName': licenseName,
      'licenseUrl': licenseUrl,
      'isExternalReferenceOnly': isExternalReferenceOnly,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WikimediaArticleSummaryImpl extends WikimediaArticleSummary {
  _WikimediaArticleSummaryImpl({
    required String title,
    required String languageCode,
    String? description,
    required String extract,
    required String sourceUrl,
    String? thumbnailUrl,
    required String attribution,
    required String licenseName,
    required String licenseUrl,
    required bool isExternalReferenceOnly,
  }) : super._(
         title: title,
         languageCode: languageCode,
         description: description,
         extract: extract,
         sourceUrl: sourceUrl,
         thumbnailUrl: thumbnailUrl,
         attribution: attribution,
         licenseName: licenseName,
         licenseUrl: licenseUrl,
         isExternalReferenceOnly: isExternalReferenceOnly,
       );

  /// Returns a shallow copy of this [WikimediaArticleSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WikimediaArticleSummary copyWith({
    String? title,
    String? languageCode,
    Object? description = _Undefined,
    String? extract,
    String? sourceUrl,
    Object? thumbnailUrl = _Undefined,
    String? attribution,
    String? licenseName,
    String? licenseUrl,
    bool? isExternalReferenceOnly,
  }) {
    return WikimediaArticleSummary(
      title: title ?? this.title,
      languageCode: languageCode ?? this.languageCode,
      description: description is String? ? description : this.description,
      extract: extract ?? this.extract,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      thumbnailUrl: thumbnailUrl is String? ? thumbnailUrl : this.thumbnailUrl,
      attribution: attribution ?? this.attribution,
      licenseName: licenseName ?? this.licenseName,
      licenseUrl: licenseUrl ?? this.licenseUrl,
      isExternalReferenceOnly:
          isExternalReferenceOnly ?? this.isExternalReferenceOnly,
    );
  }
}
