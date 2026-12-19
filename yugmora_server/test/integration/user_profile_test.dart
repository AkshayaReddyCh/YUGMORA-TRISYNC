import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yugmora_server/src/generated/protocol.dart';
import 'package:yugmora_server/src/users/role_service.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given UserProfile endpoint', (sessionBuilder, endpoints) {
    Future<AuthUser> createAuthUser() {
      return AuthUser.db.insertRow(
        sessionBuilder.build(),
        AuthUser(scopeNames: {}),
      );
    }

    TestSessionBuilder authSessionFor(UuidValue authUserId) {
      return sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.uuid,
          {},
        ),
      );
    }

    test('rejects unauthenticated access to all operations', () async {
      await expectLater(
        () => endpoints.userProfile.getMyProfile(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.userProfile.updateMyProfile(
          sessionBuilder,
          preferredLanguage: 'en',
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.userProfile.getMyRoles(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'getMyProfile creates a profile once and repeated calls do not duplicate',
      () async {
        final authUser = await createAuthUser();
        final authSession = authSessionFor(authUser.id!);

        final first = await endpoints.userProfile.getMyProfile(authSession);
        expect(first.profile.authUserId, authUser.id);
        expect(first.profile.preferredLanguage, isNull);
        expect(first.profile.bio, isNull);
        expect(first.roles, isEmpty);

        final second = await endpoints.userProfile.getMyProfile(authSession);
        expect(second.profile.id, first.profile.id);

        final count = await YugmoraUserProfile.db.count(
          sessionBuilder.build(),
          where: (t) => t.authUserId.equals(authUser.id!),
        );
        expect(count, 1);
      },
    );

    test(
      'updateMyProfile supports partial updates, explicit clearing, and validation',
      () async {
        final authUser = await createAuthUser();
        final authSession = authSessionFor(authUser.id!);

        final initial = await endpoints.userProfile.updateMyProfile(
          authSession,
          preferredLanguage: 'TE',
          bio: 'Exploring local markets.',
        );
        expect(initial.profile.preferredLanguage, 'te');
        expect(initial.profile.bio, 'Exploring local markets.');

        await Future<void>.delayed(const Duration(milliseconds: 5));

        // Updating only bio preserves preferredLanguage.
        final bioOnly = await endpoints.userProfile.updateMyProfile(
          authSession,
          bio: 'Updated bio only.',
        );
        expect(bioOnly.profile.preferredLanguage, 'te');
        expect(bioOnly.profile.bio, 'Updated bio only.');
        expect(
          bioOnly.profile.updatedAt.isAfter(initial.profile.updatedAt),
          isTrue,
        );

        // Updating only preferredLanguage preserves bio.
        final langOnly = await endpoints.userProfile.updateMyProfile(
          authSession,
          preferredLanguage: 'MR',
        );
        expect(langOnly.profile.preferredLanguage, 'mr');
        expect(langOnly.profile.bio, 'Updated bio only.');

        // No-op update does not advance updatedAt.
        final noOp = await endpoints.userProfile.updateMyProfile(authSession);
        expect(noOp.profile.preferredLanguage, 'mr');
        expect(noOp.profile.bio, 'Updated bio only.');
        expect(noOp.profile.updatedAt, langOnly.profile.updatedAt);

        // Empty/whitespace bio clears bio while preserving preferredLanguage.
        final clearedBio = await endpoints.userProfile.updateMyProfile(
          authSession,
          bio: '   ',
        );
        expect(clearedBio.profile.bio, isNull);
        expect(clearedBio.profile.preferredLanguage, 'mr');

        // Empty/whitespace preferredLanguage clears preferredLanguage to null.
        final clearedLang = await endpoints.userProfile.updateMyProfile(
          authSession,
          preferredLanguage: '  ',
        );
        expect(clearedLang.profile.preferredLanguage, isNull);

        // All five supported language codes succeed.
        for (final code in ['en', 'te', 'hi', 'mr', 'kn']) {
          final res = await endpoints.userProfile.updateMyProfile(
            authSession,
            preferredLanguage: code,
          );
          expect(res.profile.preferredLanguage, code);
        }

        // Unsupported codes (including previously extra codes) are rejected.
        for (final code in ['ta', 'ml', 'bn', 'xx-invalid']) {
          await expectLater(
            () => endpoints.userProfile.updateMyProfile(
              authSession,
              preferredLanguage: code,
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'INVALID_INPUT',
              ),
            ),
          );
        }

        await expectLater(
          () => endpoints.userProfile.updateMyProfile(
            authSession,
            bio: 'a' * 501,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );
      },
    );

    test(
      'profile updates are strictly isolated per authenticated user',
      () async {
        final userA = await createAuthUser();
        final userB = await createAuthUser();
        final sessionA = authSessionFor(userA.id!);
        final sessionB = authSessionFor(userB.id!);

        await endpoints.userProfile.updateMyProfile(
          sessionA,
          preferredLanguage: 'hi',
          bio: 'User A bio',
        );
        await endpoints.userProfile.updateMyProfile(
          sessionB,
          preferredLanguage: 'kn',
          bio: 'User B bio',
        );

        final fetchedA = await endpoints.userProfile.getMyProfile(sessionA);
        final fetchedB = await endpoints.userProfile.getMyProfile(sessionB);

        expect(fetchedA.profile.preferredLanguage, 'hi');
        expect(fetchedA.profile.bio, 'User A bio');
        expect(fetchedB.profile.preferredLanguage, 'kn');
        expect(fetchedB.profile.bio, 'User B bio');
      },
    );

    test(
      'getMyRoles and userHasRole reflect DB roles and immediate revocation',
      () async {
        final userA = await createAuthUser();
        final userB = await createAuthUser();
        final sessionA = authSessionFor(userA.id!);
        final sessionB = authSessionFor(userB.id!);
        final dbSession = sessionBuilder.build();
        final now = DateTime.now().toUtc();

        final producerRow = await UserRole.db.insertRow(
          dbSession,
          UserRole(userId: userA.id!, role: AppRole.producer, createdAt: now),
        );
        await UserRole.db.insertRow(
          dbSession,
          UserRole(userId: userA.id!, role: AppRole.moderator, createdAt: now),
        );

        expect(
          await userHasRole(dbSession, userA.id!, AppRole.producer),
          isTrue,
        );
        expect(
          await userHasRole(dbSession, userA.id!, AppRole.moderator),
          isTrue,
        );
        expect(
          await userHasRole(dbSession, userA.id!, AppRole.admin),
          isFalse,
        );

        final rolesA = await endpoints.userProfile.getMyRoles(sessionA);
        expect(rolesA, [AppRole.producer, AppRole.moderator]);

        final rolesB = await endpoints.userProfile.getMyRoles(sessionB);
        expect(rolesB, isEmpty);

        // Revoking directly in DB takes effect immediately on next call.
        await UserRole.db.deleteRow(dbSession, producerRow);
        expect(
          await userHasRole(dbSession, userA.id!, AppRole.producer),
          isFalse,
        );
        final afterRevoke = await endpoints.userProfile.getMyRoles(sessionA);
        expect(afterRevoke, [AppRole.moderator]);
      },
    );

    test(
      'unique constraints reject duplicate profile authUserId and (userId, role)',
      () async {
        final user = await createAuthUser();
        final dbSession = sessionBuilder.build();
        final now = DateTime.now().toUtc();

        await YugmoraUserProfile.db.insertRow(
          dbSession,
          YugmoraUserProfile(
            authUserId: user.id!,
            createdAt: now,
            updatedAt: now,
          ),
        );

        await expectLater(
          () => YugmoraUserProfile.db.insertRow(
            dbSession,
            YugmoraUserProfile(
              authUserId: user.id!,
              createdAt: now,
              updatedAt: now,
            ),
          ),
          throwsA(isA<DatabaseUniqueViolationException>()),
        );

        await UserRole.db.insertRow(
          dbSession,
          UserRole(userId: user.id!, role: AppRole.admin, createdAt: now),
        );

        await expectLater(
          () => UserRole.db.insertRow(
            dbSession,
            UserRole(userId: user.id!, role: AppRole.admin, createdAt: now),
          ),
          throwsA(isA<DatabaseUniqueViolationException>()),
        );
      },
    );

    test(
      'UUID foreign keys reject missing AuthUser on both tables and cascade delete',
      () async {
        final dbSession = sessionBuilder.build();
        final missingUserId = const Uuid().v4obj();
        final now = DateTime.now().toUtc();

        await expectLater(
          () => YugmoraUserProfile.db.insertRow(
            dbSession,
            YugmoraUserProfile(
              authUserId: missingUserId,
              createdAt: now,
              updatedAt: now,
            ),
          ),
          throwsA(isA<DatabaseForeignKeyViolationException>()),
        );

        await expectLater(
          () => UserRole.db.insertRow(
            dbSession,
            UserRole(
              userId: missingUserId,
              role: AppRole.producer,
              createdAt: now,
            ),
          ),
          throwsA(isA<DatabaseForeignKeyViolationException>()),
        );

        final user = await createAuthUser();
        await YugmoraUserProfile.db.insertRow(
          dbSession,
          YugmoraUserProfile(
            authUserId: user.id!,
            createdAt: now,
            updatedAt: now,
          ),
        );
        await UserRole.db.insertRow(
          dbSession,
          UserRole(userId: user.id!, role: AppRole.producer, createdAt: now),
        );

        await AuthUser.db.deleteRow(dbSession, user);

        final remainingProfiles = await YugmoraUserProfile.db.count(
          dbSession,
          where: (t) => t.authUserId.equals(user.id!),
        );
        final remainingRoles = await UserRole.db.count(
          dbSession,
          where: (t) => t.userId.equals(user.id!),
        );
        expect(remainingProfiles, 0);
        expect(remainingRoles, 0);
      },
    );
  });

  withServerpod(
    'Given UserProfile concurrent profile creation',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      test(
        'concurrent getMyProfile calls return valid profile without duplicates',
        () async {
          final dbSession = sessionBuilder.build();
          final authUser = await AuthUser.db.insertRow(
            dbSession,
            AuthUser(scopeNames: {}),
          );
          final authSession = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              authUser.id!.uuid,
              {},
            ),
          );

          try {
            final results = await Future.wait([
              endpoints.userProfile.getMyProfile(authSession),
              endpoints.userProfile.getMyProfile(authSession),
            ]);

            expect(results[0].profile.authUserId, authUser.id);
            expect(results[1].profile.authUserId, authUser.id);
            expect(results[0].profile.id, results[1].profile.id);

            final count = await YugmoraUserProfile.db.count(
              dbSession,
              where: (t) => t.authUserId.equals(authUser.id!),
            );
            expect(count, 1);
          } finally {
            // Cascades to yugmora_user_profiles.
            await AuthUser.db.deleteRow(dbSession, authUser);
          }
        },
      );
    },
  );
}
