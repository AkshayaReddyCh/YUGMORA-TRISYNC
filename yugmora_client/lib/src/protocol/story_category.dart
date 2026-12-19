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

/// Categories for stories linked to a place in Yugmora.
enum StoryCategory implements _isc.SerializableModel {
  history,
  personal_memory,
  community_story,
  local_legend,
  living_culture;

  static StoryCategory fromJson(String name) {
    switch (name) {
      case 'history':
        return StoryCategory.history;
      case 'personal_memory':
        return StoryCategory.personal_memory;
      case 'community_story':
        return StoryCategory.community_story;
      case 'local_legend':
        return StoryCategory.local_legend;
      case 'living_culture':
        return StoryCategory.living_culture;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "StoryCategory"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
