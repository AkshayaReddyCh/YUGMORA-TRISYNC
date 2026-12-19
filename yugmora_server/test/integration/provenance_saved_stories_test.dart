import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yugmora_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given Phase 4A Story Provenance, Approved Media, and Saved Stories',
    (sessionBuilder, endpoints) {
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
            name: 'Provenance Plaza',
            description: 'Demo place',
            latitude: 17.44,
            longitude: 78.35,
            address: 'Demo Avenue',
            category: 'heritage',
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      Future<MediaAsset> uploadAsset(
        TestSessionBuilder authSession,
        int contributionId, {
        required MediaType mediaType,
        required String filename,
        required String mimeType,
        required List<int> bytes,
      }) async {
        final ticket = await endpoints.media.requestUpload(
          authSession,
          contributionId,
          mediaType: mediaType,
          originalFilename: filename,
          mimeType: mimeType,
          byteSize: bytes.length,
        );
        final session = authSession.build();
        await session.storage.storeFile(
          storageId: ticket.mediaAsset.storageId,
          path: ticket.mediaAsset.storagePath,
          byteData: ByteData.view(Uint8List.fromList(bytes).buffer),
        );
        await session.db.unsafeExecute(
          'UPDATE serverpod_cloud_storage SET verified = false '
          'WHERE "storageId" = @storageId AND path = @path',
          parameters: QueryParameters.named({
            'storageId': ticket.mediaAsset.storageId,
            'path': ticket.mediaAsset.storagePath,
          }),
        );
        return endpoints.media.finalizeUpload(
          authSession,
          ticket.mediaAsset.id!,
        );
      }

      test(
        'approval copies multiple evidence records to StorySource and promotes media from private to public',
        () async {
          final contributor = await createAuthUser();
          final moderator = await createAuthUser(role: AppRole.moderator);
          final reader = await createAuthUser();

          final contributorSession = authSessionFor(contributor.id!);
          final modSession = authSessionFor(moderator.id!);
          final readerSession = authSessionFor(reader.id!);
          final place = await insertPlace();

          final draft = await endpoints.contribution.createDraft(
            contributorSession,
            placeId: place.id,
            title: 'Clock Tower Archives',
            originalContent: 'Built in the early twentieth century.',
            originalLanguage: 'en',
            proposedCategory: StoryCategory.history,
          );

          final photo = await uploadAsset(
            contributorSession,
            draft.id!,
            mediaType: MediaType.image,
            filename: 'clock.jpg',
            mimeType: 'image/jpeg',
            bytes: [1, 2, 3, 4, 5],
          );
          final pdf = await uploadAsset(
            contributorSession,
            draft.id!,
            mediaType: MediaType.document,
            filename: 'gazetteer.pdf',
            mimeType: 'application/pdf',
            bytes: [9, 8, 7, 6],
          );

          // Unapproved private media cannot be accessed via public endpoint or by reader.
          await expectLater(
            () => endpoints.story.getPublicStoryMediaUrl(
              sessionBuilder,
              photo.id!,
            ),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
            ),
          );
          await expectLater(
            () => endpoints.media.getDownloadUrl(readerSession, photo.id!),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
            ),
          );

          await endpoints.contributionEvidence.addEvidence(
            contributorSession,
            draft.id!,
            sourceType: EvidenceSourceType.archive,
            title: 'Municipal Gazette 1912',
            authorOrPublisher: 'City Archives',
            excerpt: 'Section 4: Clock tower erection.',
            mediaAssetId: pdf.id,
          );
          await endpoints.contributionEvidence.addEvidence(
            contributorSession,
            draft.id!,
            sourceType: EvidenceSourceType.wikimedia,
            title: 'Clock Tower Wiki',
            url: 'https://en.wikipedia.org/wiki/Clock_tower',
            licenseNote: 'CC BY-SA 4.0',
          );

          final submitted = await endpoints.contribution.submitContribution(
            contributorSession,
            draft.id!,
            expectedVersion: draft.version,
          );

          final approved = await endpoints.moderation.approveContribution(
            modSession,
            submitted.id!,
            expectedVersion: submitted.version,
            credibilityLabel: CredibilityLabel.documented_history,
          );
          final storyId = approved.publishedStory!.id!;

          // Reader (public & authenticated) gets story detail with both provenance records & promoted media.
          final detail = await endpoints.story.getStoryDetailWithProvenance(
            readerSession,
            storyId,
          );
          expect(detail.story.id, storyId);
          expect(detail.sources.length, 2);
          expect(detail.sources[0].title, 'Municipal Gazette 1912');
          expect(detail.sources[0].contributionEvidenceId, isNotNull);
          expect(detail.sources[0].mediaAssetId, pdf.id);
          expect(detail.sources[1].title, 'Clock Tower Wiki');
          expect(detail.sources[1].licenseNote, 'CC BY-SA 4.0');

          expect(detail.media.length, 2);
          for (final asset in detail.media) {
            expect(asset.storageId, 'public');
            expect(asset.storyId, storyId);
          }

          // Public URL works for promoted media; old private object is removed.
          final publicUrl = await endpoints.story.getPublicStoryMediaUrl(
            sessionBuilder,
            photo.id!,
          );
          expect(publicUrl, isNotEmpty);

          final readerUrl = await endpoints.media.getDownloadUrl(
            readerSession,
            pdf.id!,
          );
          expect(readerUrl, isNotEmpty);

          final dbSession = sessionBuilder.build();
          expect(
            await dbSession.storage.fileExists(
              storageId: 'private',
              path: photo.storagePath,
            ),
            isFalse,
          );
          expect(
            await dbSession.storage.fileExists(
              storageId: 'public',
              path: detail.media.first.storagePath,
            ),
            isTrue,
          );
        },
      );

      test(
        'approval with no evidence succeeds for personal_memory and creates zero StorySource rows',
        () async {
          final contributor = await createAuthUser();
          final moderator = await createAuthUser(role: AppRole.moderator);
          final contributorSession = authSessionFor(contributor.id!);
          final modSession = authSessionFor(moderator.id!);
          final place = await insertPlace();

          final draft = await endpoints.contribution.createDraft(
            contributorSession,
            placeId: place.id,
            title: 'Grandfather Tea Stall',
            originalContent: 'He used to buy jalebis here.',
            originalLanguage: 'hi',
            proposedCategory: StoryCategory.personal_memory,
          );
          final submitted = await endpoints.contribution.submitContribution(
            contributorSession,
            draft.id!,
            expectedVersion: draft.version,
          );

          final approved = await endpoints.moderation.approveContribution(
            modSession,
            submitted.id!,
            expectedVersion: submitted.version,
            credibilityLabel: CredibilityLabel.personal_memory,
          );

          final detail = await endpoints.story.getStoryDetailWithProvenance(
            sessionBuilder,
            approved.publishedStory!.id!,
          );
          expect(detail.sources, isEmpty);
          expect(detail.media, isEmpty);
          expect(detail.isSaved, isFalse);
        },
      );

      test(
        'saved stories enforce auth, prevent duplicates, support unsaving, and isolate users',
        () async {
          await expectLater(
            () => endpoints.savedStory.saveStory(sessionBuilder, 1),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
          await expectLater(
            () => endpoints.savedStory.listSavedStories(
              sessionBuilder,
              limit: 10,
              offset: 0,
            ),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );

          final userA = await createAuthUser();
          final userB = await createAuthUser();
          final sessionA = authSessionFor(userA.id!);
          final sessionB = authSessionFor(userB.id!);
          final place = await insertPlace();
          final now = DateTime.now().toUtc();

          final story1 = await Story.db.insertRow(
            sessionBuilder.build(),
            Story(
              placeId: place.id!,
              title: 'Saved Story One',
              content: 'Content 1',
              category: StoryCategory.living_culture,
              language: 'en',
              credibilityLabel: CredibilityLabel.community_corroborated,
              createdAt: now,
              updatedAt: now,
            ),
          );
          final story2 = await Story.db.insertRow(
            sessionBuilder.build(),
            Story(
              placeId: place.id!,
              title: 'Saved Story Two',
              content: 'Content 2',
              category: StoryCategory.local_legend,
              language: 'en',
              credibilityLabel: CredibilityLabel.local_legend,
              createdAt: now,
              updatedAt: now,
            ),
          );

          // Saving nonexistent story fails with NOT_FOUND.
          await expectLater(
            () => endpoints.savedStory.saveStory(sessionA, 999999),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'NOT_FOUND'),
            ),
          );

          // Duplicate saves return same bookmark without duplicate DB rows.
          final firstSave = await endpoints.savedStory.saveStory(
            sessionA,
            story1.id!,
          );
          final duplicateSave = await endpoints.savedStory.saveStory(
            sessionA,
            story1.id!,
          );
          expect(duplicateSave.id, firstSave.id);

          await endpoints.savedStory.saveStory(sessionA, story2.id!);

          final detailA = await endpoints.story.getStoryDetailWithProvenance(
            sessionA,
            story1.id!,
          );
          expect(detailA.isSaved, isTrue);

          final detailB = await endpoints.story.getStoryDetailWithProvenance(
            sessionB,
            story1.id!,
          );
          expect(detailB.isSaved, isFalse);

          final listA = await endpoints.savedStory.listSavedStories(
            sessionA,
            limit: 10,
            offset: 0,
          );
          expect(listA.totalCount, 2);
          expect(
            listA.items.map((i) => i.story.id),
            [story2.id, story1.id],
          );

          final listB = await endpoints.savedStory.listSavedStories(
            sessionB,
            limit: 10,
            offset: 0,
          );
          expect(listB.totalCount, 0);

          // Unsave removes only userA's bookmark.
          expect(
            await endpoints.savedStory.unsaveStory(sessionA, story1.id!),
            isTrue,
          );
          expect(
            await endpoints.savedStory.unsaveStory(sessionA, story1.id!),
            isFalse,
          );

          final afterUnsave = await endpoints.savedStory.listSavedStories(
            sessionA,
            limit: 10,
            offset: 0,
          );
          expect(afterUnsave.totalCount, 1);
          expect(afterUnsave.items.single.story.id, story2.id);
        },
      );
    },
  );
}
