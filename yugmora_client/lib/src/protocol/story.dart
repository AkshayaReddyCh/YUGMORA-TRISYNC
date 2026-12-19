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
import 'credibility_label.dart' as _ikmt34nj;
import 'story_category.dart' as _igjb5au9;

/// A story, memory, legend, or living-culture entry linked to a Place.
abstract class Story
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Story._({
    this.id,
    required this.placeId,
    required this.title,
    required this.content,
    required this.category,
    required this.language,
    required this.credibilityLabel,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Story({
    int? id,
    required int placeId,
    required String title,
    required String content,
    required _igjb5au9.StoryCategory category,
    required String language,
    required _ikmt34nj.CredibilityLabel credibilityLabel,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StoryImpl;

  factory Story.fromJson(Map<String, dynamic> jsonSerialization) {
    return Story(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as int,
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      category: _igjb5au9.StoryCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      language: jsonSerialization['language'] as String,
      credibilityLabel: _ikmt34nj.CredibilityLabel.fromJson(
        (jsonSerialization['credibilityLabel'] as String),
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

  int placeId;

  String title;

  String content;

  _igjb5au9.StoryCategory category;

  String language;

  _ikmt34nj.CredibilityLabel credibilityLabel;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Story copyWith({
    int? id,
    int? placeId,
    String? title,
    String? content,
    _igjb5au9.StoryCategory? category,
    String? language,
    _ikmt34nj.CredibilityLabel? credibilityLabel,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'content': content,
      'category': category.toJson(),
      'language': language,
      'credibilityLabel': credibilityLabel.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Story',
      if (id != null) 'id': id,
      'placeId': placeId,
      'title': title,
      'content': content,
      'category': category.toJson(),
      'language': language,
      'credibilityLabel': credibilityLabel.toJson(),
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

class _StoryImpl extends Story {
  _StoryImpl({
    int? id,
    required int placeId,
    required String title,
    required String content,
    required _igjb5au9.StoryCategory category,
    required String language,
    required _ikmt34nj.CredibilityLabel credibilityLabel,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         placeId: placeId,
         title: title,
         content: content,
         category: category,
         language: language,
         credibilityLabel: credibilityLabel,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Story]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Story copyWith({
    Object? id = _Undefined,
    int? placeId,
    String? title,
    String? content,
    _igjb5au9.StoryCategory? category,
    String? language,
    _ikmt34nj.CredibilityLabel? credibilityLabel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Story(
      id: id is int? ? id : this.id,
      placeId: placeId ?? this.placeId,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      language: language ?? this.language,
      credibilityLabel: credibilityLabel ?? this.credibilityLabel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
