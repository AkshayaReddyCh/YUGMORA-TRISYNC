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

/// App-specific profile metadata linked 1:1 to a Serverpod Auth user.
abstract class YugmoraUserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  YugmoraUserProfile._({
    this.id,
    required this.authUserId,
    this.preferredLanguage,
    this.bio,
    required this.createdAt,
    required this.updatedAt,
  });

  factory YugmoraUserProfile({
    int? id,
    required _isc.UuidValue authUserId,
    String? preferredLanguage,
    String? bio,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _YugmoraUserProfileImpl;

  factory YugmoraUserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return YugmoraUserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      preferredLanguage: jsonSerialization['preferredLanguage'] as String?,
      bio: jsonSerialization['bio'] as String?,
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

  _isc.UuidValue authUserId;

  String? preferredLanguage;

  String? bio;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [YugmoraUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  YugmoraUserProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    String? preferredLanguage,
    String? bio,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'YugmoraUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (preferredLanguage != null) 'preferredLanguage': preferredLanguage,
      if (bio != null) 'bio': bio,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'YugmoraUserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (preferredLanguage != null) 'preferredLanguage': preferredLanguage,
      if (bio != null) 'bio': bio,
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

class _YugmoraUserProfileImpl extends YugmoraUserProfile {
  _YugmoraUserProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    String? preferredLanguage,
    String? bio,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         preferredLanguage: preferredLanguage,
         bio: bio,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [YugmoraUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  YugmoraUserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    Object? preferredLanguage = _Undefined,
    Object? bio = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return YugmoraUserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      preferredLanguage: preferredLanguage is String?
          ? preferredLanguage
          : this.preferredLanguage,
      bio: bio is String? ? bio : this.bio,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
