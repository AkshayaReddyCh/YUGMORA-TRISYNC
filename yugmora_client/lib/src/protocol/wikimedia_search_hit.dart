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

/// Wikimedia REST search hit (external reference only).
abstract class WikimediaSearchHit
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WikimediaSearchHit._({
    required this.title,
    required this.pageKey,
    required this.languageCode,
    this.description,
    this.excerpt,
    required this.sourceUrl,
    this.thumbnailUrl,
  });

  factory WikimediaSearchHit({
    required String title,
    required String pageKey,
    required String languageCode,
    String? description,
    String? excerpt,
    required String sourceUrl,
    String? thumbnailUrl,
  }) = _WikimediaSearchHitImpl;

  factory WikimediaSearchHit.fromJson(Map<String, dynamic> jsonSerialization) {
    return WikimediaSearchHit(
      title: jsonSerialization['title'] as String,
      pageKey: jsonSerialization['pageKey'] as String,
      languageCode: jsonSerialization['languageCode'] as String,
      description: jsonSerialization['description'] as String?,
      excerpt: jsonSerialization['excerpt'] as String?,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      thumbnailUrl: jsonSerialization['thumbnailUrl'] as String?,
    );
  }

  String title;

  String pageKey;

  String languageCode;

  String? description;

  String? excerpt;

  String sourceUrl;

  String? thumbnailUrl;

  /// Returns a shallow copy of this [WikimediaSearchHit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WikimediaSearchHit copyWith({
    String? title,
    String? pageKey,
    String? languageCode,
    String? description,
    String? excerpt,
    String? sourceUrl,
    String? thumbnailUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WikimediaSearchHit',
      'title': title,
      'pageKey': pageKey,
      'languageCode': languageCode,
      if (description != null) 'description': description,
      if (excerpt != null) 'excerpt': excerpt,
      'sourceUrl': sourceUrl,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WikimediaSearchHit',
      'title': title,
      'pageKey': pageKey,
      'languageCode': languageCode,
      if (description != null) 'description': description,
      if (excerpt != null) 'excerpt': excerpt,
      'sourceUrl': sourceUrl,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WikimediaSearchHitImpl extends WikimediaSearchHit {
  _WikimediaSearchHitImpl({
    required String title,
    required String pageKey,
    required String languageCode,
    String? description,
    String? excerpt,
    required String sourceUrl,
    String? thumbnailUrl,
  }) : super._(
         title: title,
         pageKey: pageKey,
         languageCode: languageCode,
         description: description,
         excerpt: excerpt,
         sourceUrl: sourceUrl,
         thumbnailUrl: thumbnailUrl,
       );

  /// Returns a shallow copy of this [WikimediaSearchHit]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WikimediaSearchHit copyWith({
    String? title,
    String? pageKey,
    String? languageCode,
    Object? description = _Undefined,
    Object? excerpt = _Undefined,
    String? sourceUrl,
    Object? thumbnailUrl = _Undefined,
  }) {
    return WikimediaSearchHit(
      title: title ?? this.title,
      pageKey: pageKey ?? this.pageKey,
      languageCode: languageCode ?? this.languageCode,
      description: description is String? ? description : this.description,
      excerpt: excerpt is String? ? excerpt : this.excerpt,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      thumbnailUrl: thumbnailUrl is String? ? thumbnailUrl : this.thumbnailUrl,
    );
  }
}
