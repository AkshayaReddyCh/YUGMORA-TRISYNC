import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'role_service.dart';

/// Authenticated endpoint for managing the caller's own Yugmora app profile
/// and inspecting assigned application roles.
///
/// Role assignment is intentionally NOT exposed here; roles are granted or
/// revoked strictly via authorized server-side administrative processes.
class UserProfileEndpoint extends Endpoint {
  static const int _maxBioLength = 500;

  static const Set<String> _supportedLanguages = {
    'en', // English
    'te', // Telugu
    'hi', // Hindi
    'mr', // Marathi
    'kn', // Kannada
  };

  @override
  bool get requireLogin => true;

  /// Retrieves the authenticated user's Yugmora profile (creating one if it
  /// does not yet exist) together with their assigned application roles.
  Future<UserProfileResponse> getMyProfile(Session session) async {
    final authUserId = _requireAuthUserId(session);
    final profile = await _getOrCreateProfile(session, authUserId);
    final roles = await getRolesForUser(session, authUserId);
    return UserProfileResponse(profile: profile, roles: roles);
  }

  /// Partially updates [preferredLanguage] and/or [bio] on the authenticated
  /// user's own profile. Ownership is always derived from the session.
  ///
  /// Partial-update semantics:
  /// - Passing `null` preserves the existing stored value for that field.
  /// - Passing an empty or whitespace-only string explicitly clears that field
  ///   to `null`.
  /// - Non-empty [preferredLanguage] values are trimmed, lowercased, and
  ///   validated against the supported codes (`en`, `te`, `hi`, `mr`, `kn`).
  /// - Non-empty [bio] values are trimmed and must be at most 500 characters.
  /// - `updatedAt` is updated only when at least one field actually changes.
  Future<UserProfileResponse> updateMyProfile(
    Session session, {
    String? preferredLanguage,
    String? bio,
  }) async {
    final authUserId = _requireAuthUserId(session);

    final shouldUpdateLanguage = preferredLanguage != null;
    String? requestedLanguage;
    if (preferredLanguage != null) {
      final candidate = preferredLanguage.trim().toLowerCase();
      if (candidate.isEmpty) {
        requestedLanguage = null;
      } else if (!_supportedLanguages.contains(candidate)) {
        throw ApiException(
          code: 'INVALID_INPUT',
          message:
              'Unsupported preferredLanguage "$preferredLanguage". '
              'Supported codes: ${_supportedLanguages.join(', ')}.',
        );
      } else {
        requestedLanguage = candidate;
      }
    }

    final shouldUpdateBio = bio != null;
    String? requestedBio;
    if (bio != null) {
      final trimmed = bio.trim();
      if (trimmed.length > _maxBioLength) {
        throw ApiException(
          code: 'INVALID_INPUT',
          message: 'bio must be at most $_maxBioLength characters.',
        );
      }
      requestedBio = trimmed.isEmpty ? null : trimmed;
    }

    final existing = await _getOrCreateProfile(session, authUserId);
    final nextLanguage = shouldUpdateLanguage
        ? requestedLanguage
        : existing.preferredLanguage;
    final nextBio = shouldUpdateBio ? requestedBio : existing.bio;

    final hasChanges =
        nextLanguage != existing.preferredLanguage || nextBio != existing.bio;

    final resultProfile = hasChanges
        ? await YugmoraUserProfile.db.updateRow(
            session,
            YugmoraUserProfile(
              id: existing.id,
              authUserId: existing.authUserId,
              preferredLanguage: nextLanguage,
              bio: nextBio,
              createdAt: existing.createdAt,
              updatedAt: DateTime.now().toUtc(),
            ),
          )
        : existing;

    final roles = await getRolesForUser(session, authUserId);
    return UserProfileResponse(profile: resultProfile, roles: roles);
  }

  /// Returns the application roles currently assigned to the authenticated user.
  Future<List<AppRole>> getMyRoles(Session session) async {
    final authUserId = _requireAuthUserId(session);
    return getRolesForUser(session, authUserId);
  }

  UuidValue _requireAuthUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw ApiException(
        code: 'UNAUTHENTICATED',
        message: 'Authentication is required.',
      );
    }
    return authInfo.authUserId;
  }

  Future<YugmoraUserProfile> _getOrCreateProfile(
    Session session,
    UuidValue authUserId,
  ) async {
    final existing = await YugmoraUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      return existing;
    }

    final now = DateTime.now().toUtc();
    try {
      return await YugmoraUserProfile.db.insertRow(
        session,
        YugmoraUserProfile(
          authUserId: authUserId,
          preferredLanguage: null,
          bio: null,
          createdAt: now,
          updatedAt: now,
        ),
      );
    } on DatabaseUniqueViolationException {
      // Another concurrent request created the profile for this authUserId.
      final retry = await YugmoraUserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      if (retry != null) {
        return retry;
      }
      rethrow;
    }
  }
}
