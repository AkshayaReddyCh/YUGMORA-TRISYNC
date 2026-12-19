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
import 'story_category.dart' as _igjb5au9;
import 'story_source.dart' as _iicv6qf0;

/// AI-assisted summary of an approved, published story with preserved provenance.
abstract class StorySummaryResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StorySummaryResponse._({
    required this.storyId,
    required this.languageCode,
    required this.credibilityLabel,
    required this.category,
    required this.summary,
    required this.sources,
    required this.model,
    required this.isAiAssisted,
  });

  factory StorySummaryResponse({
    required int storyId,
    required String languageCode,
    required _ikmt34nj.CredibilityLabel credibilityLabel,
    required _igjb5au9.StoryCategory category,
    required String summary,
    required List<_iicv6qf0.StorySource> sources,
    required String model,
    required bool isAiAssisted,
  }) = _StorySummaryResponseImpl;

  factory StorySummaryResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StorySummaryResponse(
      storyId: jsonSerialization['storyId'] as int,
      languageCode: jsonSerialization['languageCode'] as String,
      credibilityLabel: _ikmt34nj.CredibilityLabel.fromJson(
        (jsonSerialization['credibilityLabel'] as String),
      ),
      category: _igjb5au9.StoryCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      summary: jsonSerialization['summary'] as String,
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

  String languageCode;

  _ikmt34nj.CredibilityLabel credibilityLabel;

  _igjb5au9.StoryCategory category;

  String summary;

  List<_iicv6qf0.StorySource> sources;

  String model;

  bool isAiAssisted;

  /// Returns a shallow copy of this [StorySummaryResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StorySummaryResponse copyWith({
    int? storyId,
    String? languageCode,
    _ikmt34nj.CredibilityLabel? credibilityLabel,
    _igjb5au9.StoryCategory? category,
    String? summary,
    List<_iicv6qf0.StorySource>? sources,
    String? model,
    bool? isAiAssisted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StorySummaryResponse',
      'storyId': storyId,
      'languageCode': languageCode,
      'credibilityLabel': credibilityLabel.toJson(),
      'category': category.toJson(),
      'summary': summary,
      'sources': sources.toJson(valueToJson: (v) => v.toJson()),
      'model': model,
      'isAiAssisted': isAiAssisted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StorySummaryResponse',
      'storyId': storyId,
      'languageCode': languageCode,
      'credibilityLabel': credibilityLabel.toJson(),
      'category': category.toJson(),
      'summary': summary,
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

class _StorySummaryResponseImpl extends StorySummaryResponse {
  _StorySummaryResponseImpl({
    required int storyId,
    required String languageCode,
    required _ikmt34nj.CredibilityLabel credibilityLabel,
    required _igjb5au9.StoryCategory category,
    required String summary,
    required List<_iicv6qf0.StorySource> sources,
    required String model,
    required bool isAiAssisted,
  }) : super._(
         storyId: storyId,
         languageCode: languageCode,
         credibilityLabel: credibilityLabel,
         category: category,
         summary: summary,
         sources: sources,
         model: model,
         isAiAssisted: isAiAssisted,
       );

  /// Returns a shallow copy of this [StorySummaryResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StorySummaryResponse copyWith({
    int? storyId,
    String? languageCode,
    _ikmt34nj.CredibilityLabel? credibilityLabel,
    _igjb5au9.StoryCategory? category,
    String? summary,
    List<_iicv6qf0.StorySource>? sources,
    String? model,
    bool? isAiAssisted,
  }) {
    return StorySummaryResponse(
      storyId: storyId ?? this.storyId,
      languageCode: languageCode ?? this.languageCode,
      credibilityLabel: credibilityLabel ?? this.credibilityLabel,
      category: category ?? this.category,
      summary: summary ?? this.summary,
      sources: sources ?? this.sources.map((e0) => e0.copyWith()).toList(),
      model: model ?? this.model,
      isAiAssisted: isAiAssisted ?? this.isAiAssisted,
    );
  }
}
