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
import 'media_asset.dart' as _ivzdqkik;
import 'story.dart' as _ixuwv6na;
import 'story_source.dart' as _iicv6qf0;

/// Detailed view of a published story including provenance sources, public media, and bookmark status.
abstract class StoryDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryDetail._({
    required this.story,
    required this.sources,
    required this.media,
    required this.isSaved,
  });

  factory StoryDetail({
    required _ixuwv6na.Story story,
    required List<_iicv6qf0.StorySource> sources,
    required List<_ivzdqkik.MediaAsset> media,
    required bool isSaved,
  }) = _StoryDetailImpl;

  factory StoryDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryDetail(
      story: _ihm0ww75.Protocol().deserialize<_ixuwv6na.Story>(
        jsonSerialization['story'],
      ),
      sources: _ihm0ww75.Protocol().deserialize<List<_iicv6qf0.StorySource>>(
        jsonSerialization['sources'],
      ),
      media: _ihm0ww75.Protocol().deserialize<List<_ivzdqkik.MediaAsset>>(
        jsonSerialization['media'],
      ),
      isSaved: _isc.BoolJsonExtension.fromJson(jsonSerialization['isSaved']),
    );
  }

  _ixuwv6na.Story story;

  List<_iicv6qf0.StorySource> sources;

  List<_ivzdqkik.MediaAsset> media;

  bool isSaved;

  /// Returns a shallow copy of this [StoryDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryDetail copyWith({
    _ixuwv6na.Story? story,
    List<_iicv6qf0.StorySource>? sources,
    List<_ivzdqkik.MediaAsset>? media,
    bool? isSaved,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryDetail',
      'story': story.toJson(),
      'sources': sources.toJson(valueToJson: (v) => v.toJson()),
      'media': media.toJson(valueToJson: (v) => v.toJson()),
      'isSaved': isSaved,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryDetail',
      'story': story.toJsonForProtocol(),
      'sources': sources.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'media': media.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'isSaved': isSaved,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StoryDetailImpl extends StoryDetail {
  _StoryDetailImpl({
    required _ixuwv6na.Story story,
    required List<_iicv6qf0.StorySource> sources,
    required List<_ivzdqkik.MediaAsset> media,
    required bool isSaved,
  }) : super._(
         story: story,
         sources: sources,
         media: media,
         isSaved: isSaved,
       );

  /// Returns a shallow copy of this [StoryDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryDetail copyWith({
    _ixuwv6na.Story? story,
    List<_iicv6qf0.StorySource>? sources,
    List<_ivzdqkik.MediaAsset>? media,
    bool? isSaved,
  }) {
    return StoryDetail(
      story: story ?? this.story.copyWith(),
      sources: sources ?? this.sources.map((e0) => e0.copyWith()).toList(),
      media: media ?? this.media.map((e0) => e0.copyWith()).toList(),
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
