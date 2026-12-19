import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yugmora_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Phase 3 Moderation endpoint', (
    sessionBuilder,
    endpoints,
  ) {
    Future<AuthUser> createAuthUser({AppRole? role}) async {
      final dbSession = sessionBuilder.build();
      final user = await AuthUser.db.insertRow(
        dbSession,
        AuthUser(scopeNames: {}),
      );
      if (role != null) {
        await UserRole.db.insertRow(
          dbSession,
          UserRole(
            userId: user.id!,
            role: role,
            createdAt: DateTime.now().toUtc(),
          ),
        );
      }
      return user;
    }

    TestSessionBuilder authSessionFor(UuidValue authUserId) {
      return sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.uuid,
          {},
        ),
      );
    }

    Future<Place> insertPlace() {
      final now = DateTime.now().toUtc();
      return Place.db.insertRow(
        sessionBuilder.build(),
        Place(
          name: 'Heritage Square',
          description: 'Demo place',
          latitude: 17.44,
          longitude: 78.35,
          address: 'Demo Street',
          category: 'landmark',
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    Future<Contribution> createSubmittedContribution(
      TestSessionBuilder contributorSession,
      int placeId, {
      String title = 'Old Market Well',
      String content = 'Original contributor story.',
      StoryCategory category = StoryCategory.community_story,
    }) async {
      final draft = await endpoints.contribution.createDraft(
        contributorSession,
        placeId: placeId,
        title: title,
        originalContent: content,
        originalLanguage: 'en',
        proposedCategory: category,
      );
      return endpoints.contribution.submitContribution(
        contributorSession,
        draft.id!,
        expectedVersion: draft.version,
      );
    }

    test('rejects unauthenticated and non-moderator access', () async {
      await expectLater(
        () => endpoints.moderation.listPendingContributions(
          sessionBuilder,
          limit: 10,
          offset: 0,
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );

      final ordinary = await createAuthUser();
      final ordinarySession = authSessionFor(ordinary.id!);
      final place = await insertPlace();
      final submitted = await createSubmittedContribution(
        ordinarySession,
        place.id!,
      );

      await expectLater(
        () => endpoints.moderation.listPendingContributions(
          ordinarySession,
          limit: 10,
          offset: 0,
        ),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );
      await expectLater(
        () => endpoints.moderation.getContributionForReview(
          ordinarySession,
          submitted.id!,
        ),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );
      await expectLater(
        () => endpoints.moderation.approveContribution(
          ordinarySession,
          submitted.id!,
          expectedVersion: submitted.version,
          credibilityLabel: CredibilityLabel.community_corroborated,
        ),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );
      await expectLater(
        () => endpoints.moderation.rejectContribution(
          ordinarySession,
          submitted.id!,
          expectedVersion: submitted.version,
          reason: 'Not allowed',
        ),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );
      await expectLater(
        () => endpoints.moderation.requestChanges(
          ordinarySession,
          submitted.id!,
          expectedVersion: submitted.version,
          reason: 'Not allowed',
        ),
        throwsA(isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN')),
      );
    });

    test(
      'prevents contributors from moderating their own submissions',
      () async {
        final modContributor = await createAuthUser(role: AppRole.moderator);
        final modSession = authSessionFor(modContributor.id!);
        final place = await insertPlace();
        final ownSubmission = await createSubmittedContribution(
          modSession,
          place.id!,
        );

        await expectLater(
          () => endpoints.moderation.approveContribution(
            modSession,
            ownSubmission.id!,
            expectedVersion: ownSubmission.version,
            credibilityLabel: CredibilityLabel.personal_memory,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );
        await expectLater(
          () => endpoints.moderation.rejectContribution(
            modSession,
            ownSubmission.id!,
            expectedVersion: ownSubmission.version,
            reason: 'Self reject',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );
        await expectLater(
          () => endpoints.moderation.requestChanges(
            modSession,
            ownSubmission.id!,
            expectedVersion: ownSubmission.version,
            reason: 'Self request changes',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );
      },
    );

    test(
      'lists pending queue, retrieves evidence, enforces credibility rules, and publishes story',
      () async {
        final contributor = await createAuthUser();
        final moderator = await createAuthUser(role: AppRole.moderator);
        final contributorSession = authSessionFor(contributor.id!);
        final modSession = authSessionFor(moderator.id!);
        final place = await insertPlace();

        final c1 = await createSubmittedContribution(
          contributorSession,
          place.id!,
          title: 'First Submission',
          content: 'Preserved original text.',
          category: StoryCategory.history,
        );
        final c2 = await createSubmittedContribution(
          contributorSession,
          place.id!,
          title: 'Second Submission',
          category: StoryCategory.local_legend,
        );

        final page1 = await endpoints.moderation.listPendingContributions(
          modSession,
          limit: 1,
          offset: 0,
        );
        expect(page1.totalCount, 2);
        expect(page1.items.single.id, c1.id);

        final page2 = await endpoints.moderation.listPendingContributions(
          modSession,
          limit: 1,
          offset: 1,
        );
        expect(page2.items.single.id, c2.id);

        // Cannot approve with pending_review.
        await expectLater(
          () => endpoints.moderation.approveContribution(
            modSession,
            c1.id!,
            expectedVersion: c1.version,
            credibilityLabel: CredibilityLabel.pending_review,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        // Cannot classify as documented_history without evidence.
        await expectLater(
          () => endpoints.moderation.approveContribution(
            modSession,
            c1.id!,
            expectedVersion: c1.version,
            credibilityLabel: CredibilityLabel.documented_history,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        // Approving a legend keeps it as local_legend, not documented_history.
        final approvedLegend = await endpoints.moderation.approveContribution(
          modSession,
          c2.id!,
          expectedVersion: c2.version,
          credibilityLabel: CredibilityLabel.local_legend,
          reason: 'Clearly framed as local folklore.',
        );
        expect(approvedLegend.contribution.status, ContributionStatus.approved);
        expect(approvedLegend.publishedStory, isNotNull);
        expect(
          approvedLegend.publishedStory!.credibilityLabel,
          CredibilityLabel.local_legend,
        );
        expect(
          approvedLegend.moderationRecord.action,
          ModerationAction.approve,
        );
        expect(
          approvedLegend.moderationRecord.assignedCredibilityLabel,
          CredibilityLabel.local_legend,
        );

        // Re-moderating an approved contribution fails.
        await expectLater(
          () => endpoints.moderation.rejectContribution(
            modSession,
            c2.id!,
            expectedVersion: approvedLegend.contribution.version,
            reason: 'Too late',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_STATE'),
          ),
        );
      },
    );

    test(
      'requestChanges allows contributor edit/resubmit and preserves full audit history',
      () async {
        final contributor = await createAuthUser();
        final admin = await createAuthUser(role: AppRole.admin);
        final outsider = await createAuthUser();
        final contributorSession = authSessionFor(contributor.id!);
        final adminSession = authSessionFor(admin.id!);
        final outsiderSession = authSessionFor(outsider.id!);
        final place = await insertPlace();

        // Draft with evidence attached.
        final draft = await endpoints.contribution.createDraft(
          contributorSession,
          placeId: place.id,
          title: 'Gazetteer Record',
          originalContent: 'Initial historical note.',
          originalLanguage: 'en',
          proposedCategory: StoryCategory.history,
        );
        await endpoints.contributionEvidence.addEvidence(
          contributorSession,
          draft.id!,
          sourceType: EvidenceSourceType.archive,
          title: 'District Gazetteer 1924',
          url: 'https://example.org/gazetteer',
        );
        final submitted = await endpoints.contribution.submitContribution(
          contributorSession,
          draft.id!,
          expectedVersion: draft.version,
        );

        // Empty reason rejected.
        await expectLater(
          () => endpoints.moderation.requestChanges(
            adminSession,
            submitted.id!,
            expectedVersion: submitted.version,
            reason: '   ',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        // Request changes.
        final requested = await endpoints.moderation.requestChanges(
          adminSession,
          submitted.id!,
          expectedVersion: submitted.version,
          reason: 'Please clarify the street corner.',
        );
        expect(
          requested.contribution.status,
          ContributionStatus.changes_requested,
        );
        expect(
          requested.moderationRecord.action,
          ModerationAction.request_changes,
        );

        // Contributor edits and resubmits.
        final edited = await endpoints.contribution.updateDraft(
          contributorSession,
          draft.id!,
          expectedVersion: requested.contribution.version,
          originalContent: 'Initial historical note, north-east corner.',
        );
        final resubmitted = await endpoints.contribution.submitContribution(
          contributorSession,
          draft.id!,
          expectedVersion: edited.version,
        );
        expect(resubmitted.status, ContributionStatus.submitted);

        // Review detail shows evidence.
        final reviewDetail = await endpoints.moderation
            .getContributionForReview(
              adminSession,
              draft.id!,
            );
        expect(reviewDetail.evidence.length, 1);

        // Admin approves with documented_history now that evidence exists.
        final approved = await endpoints.moderation.approveContribution(
          adminSession,
          draft.id!,
          expectedVersion: resubmitted.version,
          credibilityLabel: CredibilityLabel.documented_history,
          reason: 'Verified against attached gazetteer.',
        );
        expect(approved.contribution.status, ContributionStatus.approved);
        expect(
          approved.publishedStory!.credibilityLabel,
          CredibilityLabel.documented_history,
        );
        expect(
          approved.contribution.originalContent,
          'Initial historical note, north-east corner.',
        );

        // Audit history contains both request_changes and approve in order.
        final history = await endpoints.moderation.getModerationHistory(
          contributorSession,
          draft.id!,
        );
        expect(history.length, 2);
        expect(history[0].action, ModerationAction.request_changes);
        expect(history[0].previousStatus, ContributionStatus.submitted);
        expect(history[0].newStatus, ContributionStatus.changes_requested);
        expect(history[1].action, ModerationAction.approve);
        expect(history[1].previousStatus, ContributionStatus.submitted);
        expect(history[1].newStatus, ContributionStatus.approved);

        // Outsider cannot read audit history.
        await expectLater(
          () => endpoints.moderation.getModerationHistory(
            outsiderSession,
            draft.id!,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );
      },
    );

    test(
      'rejectContribution enforces mandatory reason and records audit',
      () async {
        final contributor = await createAuthUser();
        final moderator = await createAuthUser(role: AppRole.moderator);
        final contributorSession = authSessionFor(contributor.id!);
        final modSession = authSessionFor(moderator.id!);
        final place = await insertPlace();
        final submitted = await createSubmittedContribution(
          contributorSession,
          place.id!,
        );

        await expectLater(
          () => endpoints.moderation.rejectContribution(
            modSession,
            submitted.id!,
            expectedVersion: submitted.version,
            reason: '',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        final rejected = await endpoints.moderation.rejectContribution(
          modSession,
          submitted.id!,
          expectedVersion: submitted.version,
          reason: 'Spam or off-topic.',
        );
        expect(rejected.contribution.status, ContributionStatus.rejected);
        expect(rejected.publishedStory, isNull);
        expect(rejected.moderationRecord.action, ModerationAction.reject);
        expect(rejected.moderationRecord.reason, 'Spam or off-topic.');

        // Stale version fails with CONFLICT or INVALID_STATE on replay.
        await expectLater(
          () => endpoints.moderation.approveContribution(
            modSession,
            submitted.id!,
            expectedVersion: submitted.version,
            credibilityLabel: CredibilityLabel.personal_memory,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_STATE'),
          ),
        );
      },
    );
  });

  withServerpod(
    'Given Phase 3 concurrent moderation',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      test(
        'concurrent moderation decisions allow only one winner and reject the other with CONFLICT',
        () async {
          final dbSession = sessionBuilder.build();
          final contributor = await AuthUser.db.insertRow(
            dbSession,
            AuthUser(scopeNames: {}),
          );
          final mod1 = await AuthUser.db.insertRow(
            dbSession,
            AuthUser(scopeNames: {}),
          );
          final mod2 = await AuthUser.db.insertRow(
            dbSession,
            AuthUser(scopeNames: {}),
          );
          final now = DateTime.now().toUtc();
          await UserRole.db.insertRow(
            dbSession,
            UserRole(userId: mod1.id!, role: AppRole.moderator, createdAt: now),
          );
          await UserRole.db.insertRow(
            dbSession,
            UserRole(userId: mod2.id!, role: AppRole.moderator, createdAt: now),
          );
          final place = await Place.db.insertRow(
            dbSession,
            Place(
              name: 'Concurrent Place',
              description: 'Demo',
              latitude: 17.4,
              longitude: 78.3,
              address: 'Demo',
              category: 'landmark',
              createdAt: now,
              updatedAt: now,
            ),
          );

          final contributorSession = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              contributor.id!.uuid,
              {},
            ),
          );
          final mod1Session = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              mod1.id!.uuid,
              {},
            ),
          );
          final mod2Session = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              mod2.id!.uuid,
              {},
            ),
          );

          try {
            final draft = await endpoints.contribution.createDraft(
              contributorSession,
              placeId: place.id,
              title: 'Concurrent Review',
              originalContent: 'Race condition check.',
              originalLanguage: 'en',
              proposedCategory: StoryCategory.personal_memory,
            );
            final submitted = await endpoints.contribution.submitContribution(
              contributorSession,
              draft.id!,
              expectedVersion: draft.version,
            );

            final outcomes = await Future.wait<Object>([
              endpoints.moderation
                  .approveContribution(
                    mod1Session,
                    submitted.id!,
                    expectedVersion: submitted.version,
                    credibilityLabel: CredibilityLabel.personal_memory,
                  )
                  .then<Object>((v) => v)
                  .catchError((Object e) => e),
              endpoints.moderation
                  .rejectContribution(
                    mod2Session,
                    submitted.id!,
                    expectedVersion: submitted.version,
                    reason: 'Concurrent reject.',
                  )
                  .then<Object>((v) => v)
                  .catchError((Object e) => e),
            ]);

            final successes = outcomes
                .whereType<ModerationDecisionResult>()
                .toList();
            final errors = outcomes.whereType<ApiException>().toList();

            expect(successes.length, 1);
            expect(errors.length, 1);
            expect(
              errors.single.code,
              anyOf('CONFLICT', 'INVALID_STATE'),
            );

            final history = await endpoints.moderation.getModerationHistory(
              mod1Session,
              submitted.id!,
            );
            expect(history.length, 1);
          } finally {
            await Place.db.deleteRow(dbSession, place);
            await AuthUser.db.deleteRow(dbSession, contributor);
            await AuthUser.db.deleteRow(dbSession, mod1);
            await AuthUser.db.deleteRow(dbSession, mod2);
          }
        },
      );
    },
  );
}
