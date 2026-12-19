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
import 'package:yugmora_client/src/protocol/protocol.dart' as _ihm0ww75;
import 'credibility_label.dart' as _ikmt34nj;
import 'story_source.dart' as _iicv6qf0;

/// AI-assisted translation of an approved, published story (separate from original text).
abstract class StoryTranslationResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryTranslationResponse._({
    required this.storyId,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.credibilityLabel,
    required this.translatedTitle,
    required this.translatedContent,
    required this.sources,
    required this.model,
    required this.isAiAssisted,
  });

  factory StoryTranslationResponse({
    required int storyId,
    required String sourceLanguage,
    required String targetLanguage,
    required _ikmt34nj.CredibilityLabel credibilityLabel,
    required String translatedTitle,
    required String translatedContent,
    required List<_iicv6qf0.StorySource> sources,
    required String model,
    required bool isAiAssisted,
  }) = _StoryTranslationResponseImpl;

  factory StoryTranslationResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StoryTranslationResponse(
      storyId: jsonSerialization['storyId'] as int,
      sourceLanguage: jsonSerialization['sourceLanguage'] as String,
      targetLanguage: jsonSerialization['targetLanguage'] as String,
      credibilityLabel: _ikmt34nj.CredibilityLabel.fromJson(
        (jsonSerialization['credibilityLabel'] as String),
      ),
      translatedTitle: jsonSerialization['translatedTitle'] as String,
      translatedContent: jsonSerialization['translatedContent'] as String,
      sources: _ihm0ww75.Protocol().deserialize<List<_iicv6qf0.StorySource>>(
        jsonSerialization['sources'],
      ),
      model: jsonSerialization['model'] as String,
      isAiAssisted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isAiAssisted'],
      ),
    );
  }

  int storyId;

  String sourceLanguage;

  String targetLanguage;

  _ikmt34nj.CredibilityLabel credibilityLabel;

  String translatedTitle;

  String translatedContent;

  List<_iicv6qf0.StorySource> sources;

  String model;

  bool isAiAssisted;

  /// Returns a shallow copy of this [StoryTranslationResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryTranslationResponse copyWith({
    int? storyId,
    String? sourceLanguage,
    String? targetLanguage,
    _ikmt34nj.CredibilityLabel? credibilityLabel,
    String? translatedTitle,
    String? translatedContent,
    List<_iicv6qf0.StorySource>? sources,
    String? model,
    bool? isAiAssisted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryTranslationResponse',
      'storyId': storyId,
      'sourceLanguage': sourceLanguage,
      'targetLanguage': targetLanguage,
      'credibilityLabel': credibilityLabel.toJson(),
      'translatedTitle': translatedTitle,
      'translatedContent': translatedContent,
      'sources': sources.toJson(valueToJson: (v) => v.toJson()),
      'model': model,
      'isAiAssisted': isAiAssisted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryTranslationResponse',
      'storyId': storyId,
      'sourceLanguage': sourceLanguage,
      'targetLanguage': targetLanguage,
      'credibilityLabel': credibilityLabel.toJson(),
      'translatedTitle': translatedTitle,
      'translatedContent': translatedContent,
      'sources': sources.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'model': model,
      'isAiAssisted': isAiAssisted,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StoryTranslationResponseImpl extends StoryTranslationResponse {
  _StoryTranslationResponseImpl({
    required int storyId,
    required String sourceLanguage,
    required String targetLanguage,
    required _ikmt34nj.CredibilityLabel credibilityLabel,
    required String translatedTitle,
    required String translatedContent,
    required List<_iicv6qf0.StorySource> sources,
    required String model,
    required bool isAiAssisted,
  }) : super._(
         storyId: storyId,
         sourceLanguage: sourceLanguage,
         targetLanguage: targetLanguage,
         credibilityLabel: credibilityLabel,
         translatedTitle: translatedTitle,
         translatedContent: translatedContent,
         sources: sources,
         model: model,
         isAiAssisted: isAiAssisted,
       );

  /// Returns a shallow copy of this [StoryTranslationResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryTranslationResponse copyWith({
    int? storyId,
    String? sourceLanguage,
    String? targetLanguage,
    _ikmt34nj.CredibilityLabel? credibilityLabel,
    String? translatedTitle,
    String? translatedContent,
    List<_iicv6qf0.StorySource>? sources,
    String? model,
    bool? isAiAssisted,
  }) {
    return StoryTranslationResponse(
      storyId: storyId ?? this.storyId,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      credibilityLabel: credibilityLabel ?? this.credibilityLabel,
      translatedTitle: translatedTitle ?? this.translatedTitle,
      translatedContent: translatedContent ?? this.translatedContent,
      sources: sources ?? this.sources.map((e0) => e0.copyWith()).toList(),
      model: model ?? this.model,
      isAiAssisted: isAiAssisted ?? this.isAiAssisted,
    );
  }
}
