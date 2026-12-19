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
import 'app_role.dart' as _iiuiw5y4;
import 'yugmora_user_profile.dart' as _ifleogx1;

/// Combined application profile and assigned roles returned to the authenticated user.
abstract class UserProfileResponse
    implements _is.SerializableModel, _is.ProtocolSerialization {
  UserProfileResponse._({
    required this.profile,
    required this.roles,
  });

  factory UserProfileResponse({
    required _ifleogx1.YugmoraUserProfile profile,
    required List<_iiuiw5y4.AppRole> roles,
  }) = _UserProfileResponseImpl;

  factory UserProfileResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfileResponse(
      profile: _it9nybbl.Protocol().deserialize<_ifleogx1.YugmoraUserProfile>(
        jsonSerialization['profile'],
      ),
      roles: _it9nybbl.Protocol().deserialize<List<_iiuiw5y4.AppRole>>(
        jsonSerialization['roles'],
      ),
    );
  }

  _ifleogx1.YugmoraUserProfile profile;

  List<_iiuiw5y4.AppRole> roles;

  /// Returns a shallow copy of this [UserProfileResponse]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserProfileResponse copyWith({
    _ifleogx1.YugmoraUserProfile? profile,
    List<_iiuiw5y4.AppRole>? roles,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfileResponse',
      'profile': profile.toJson(),
      'roles': roles.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfileResponse',
      'profile': profile.toJsonForProtocol(),
      'roles': roles.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UserProfileResponseImpl extends UserProfileResponse {
  _UserProfileResponseImpl({
    required _ifleogx1.YugmoraUserProfile profile,
    required List<_iiuiw5y4.AppRole> roles,
  }) : super._(
         profile: profile,
         roles: roles,
       );

  /// Returns a shallow copy of this [UserProfileResponse]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserProfileResponse copyWith({
    _ifleogx1.YugmoraUserProfile? profile,
    List<_iiuiw5y4.AppRole>? roles,
  }) {
    return UserProfileResponse(
      profile: profile ?? this.profile.copyWith(),
      roles: roles ?? this.roles.map((e0) => e0).toList(),
    );
  }
}
