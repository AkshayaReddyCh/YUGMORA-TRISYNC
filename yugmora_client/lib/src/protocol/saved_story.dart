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

/// Bookmark linking an authenticated user to a published Story.
abstract class SavedStory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SavedStory._({
    this.id,
    required this.userId,
    required this.storyId,
    required this.createdAt,
  });

  factory SavedStory({
    int? id,
    required _isc.UuidValue userId,
    required int storyId,
    required DateTime createdAt,
  }) = _SavedStoryImpl;

  factory SavedStory.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedStory(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      storyId: jsonSerialization['storyId'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  int storyId;

  DateTime createdAt;

  /// Returns a shallow copy of this [SavedStory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SavedStory copyWith({
    int? id,
    _isc.UuidValue? userId,
    int? storyId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedStory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'storyId': storyId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedStory',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'storyId': storyId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedStoryImpl extends SavedStory {
  _SavedStoryImpl({
    int? id,
    required _isc.UuidValue userId,
    required int storyId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         storyId: storyId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavedStory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SavedStory copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    int? storyId,
    DateTime? createdAt,
  }) {
    return SavedStory(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      storyId: storyId ?? this.storyId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
