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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:yugmora_server/src/generated/protocol.dart' as _it9nybbl;
import 'saved_story.dart' as _ikkb4c8s;
import 'story.dart' as _ixuwv6na;

/// A saved bookmark entry paired with its Story.
abstract class SavedStoryItem
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SavedStoryItem._({
    required this.savedStory,
    required this.story,
  });

  factory SavedStoryItem({
    required _ikkb4c8s.SavedStory savedStory,
    required _ixuwv6na.Story story,
  }) = _SavedStoryItemImpl;

  factory SavedStoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedStoryItem(
      savedStory: _it9nybbl.Protocol().deserialize<_ikkb4c8s.SavedStory>(
        jsonSerialization['savedStory'],
      ),
      story: _it9nybbl.Protocol().deserialize<_ixuwv6na.Story>(
        jsonSerialization['story'],
      ),
    );
  }

  _ikkb4c8s.SavedStory savedStory;

  _ixuwv6na.Story story;

  /// Returns a shallow copy of this [SavedStoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SavedStoryItem copyWith({
    _ikkb4c8s.SavedStory? savedStory,
    _ixuwv6na.Story? story,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedStoryItem',
      'savedStory': savedStory.toJson(),
      'story': story.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedStoryItem',
      'savedStory': savedStory.toJsonForProtocol(),
      'story': story.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _SavedStoryItemImpl extends SavedStoryItem {
  _SavedStoryItemImpl({
    required _ikkb4c8s.SavedStory savedStory,
    required _ixuwv6na.Story story,
  }) : super._(
         savedStory: savedStory,
         story: story,
       );

  /// Returns a shallow copy of this [SavedStoryItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SavedStoryItem copyWith({
    _ikkb4c8s.SavedStory? savedStory,
    _ixuwv6na.Story? story,
  }) {
    return SavedStoryItem(
      savedStory: savedStory ?? this.savedStory.copyWith(),
      story: story ?? this.story.copyWith(),
    );
  }
}
