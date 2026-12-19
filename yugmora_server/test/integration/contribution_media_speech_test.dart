import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yugmora_server/src/generated/protocol.dart';
import 'package:yugmora_server/src/media/media_policy.dart';
import 'package:yugmora_server/src/speech/speech_endpoint.dart';
import 'package:yugmora_server/src/speech/speech_to_text_provider.dart';

import 'test_tools/serverpod_test_tools.dart';

class _FakeSttProvider implements SpeechToTextProvider {
  _FakeSttProvider({this.result, this.error});

  final SttResult? result;
  final Exception? error;

  @override
  String get providerName => 'fake_prisma';

  @override
  Future<SttResult> transcribe({
    required Session session,
    required Uint8List audioBytes,
    required String filename,
    required String mimeType,
    required String languageCode,
    SttOutputMode outputMode = SttOutputMode.transcribe,
    bool autoDetectLanguage = false,
    List<String>? keyTerms,
  }) async {
    if (error != null) throw error!;
    return result!;
  }
}

void main() {
  tearDown(() {
    SpeechEndpoint.providerOverride = null;
  });

  withServerpod(
    'Given Phase 2B Contribution, Evidence, Media, and Speech endpoints',
    (sessionBuilder, endpoints) {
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

      Future<Place> insertPlace() {
        final now = DateTime.now().toUtc();
        return Place.db.insertRow(
          sessionBuilder.build(),
          Place(
            name: 'Demo Square',
            description: 'Demo place',
            latitude: 17.44,
            longitude: 78.35,
            address: 'Demo Road',
            category: 'market',
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      Future<MediaAsset> createUploadedAsset(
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
        // Simulate an unverified direct upload waiting for finalizeUpload.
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
        'rejects unauthenticated access across Phase 2B endpoints',
        () async {
          await expectLater(
            () => endpoints.contribution.createDraft(
              sessionBuilder,
              proposedPlaceName: 'X',
              title: 'T',
              originalContent: 'C',
              originalLanguage: 'en',
              proposedCategory: StoryCategory.community_story,
            ),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
          await expectLater(
            () => endpoints.contribution.getMyContributions(
              sessionBuilder,
              limit: 10,
              offset: 0,
            ),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
          await expectLater(
            () => endpoints.contributionEvidence.addEvidence(
              sessionBuilder,
              1,
              sourceType: EvidenceSourceType.book,
              title: 'Book',
            ),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
          await expectLater(
            () => endpoints.media.getDownloadUrl(sessionBuilder, 1),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
          await expectLater(
            () => endpoints.speech.transcribeContributionAudio(
              sessionBuilder,
              1,
              1,
            ),
            throwsA(isA<ServerpodUnauthenticatedException>()),
          );
        },
      );

      test(
        'any authenticated user can create, update with optimistic concurrency, submit, and list drafts',
        () async {
          final user = await createAuthUser();
          final other = await createAuthUser();
          final userSession = authSessionFor(user.id!);
          final otherSession = authSessionFor(other.id!);
          final place = await insertPlace();

          final draft = await endpoints.contribution.createDraft(
            userSession,
            placeId: place.id,
            title: 'Old Tea Stall',
            originalContent: 'Morning tea ritual.',
            originalLanguage: 'TE',
            proposedCategory: StoryCategory.living_culture,
          );
          expect(draft.contributorUserId, user.id);
          expect(draft.originalLanguage, 'te');
          expect(draft.status, ContributionStatus.draft);
          expect(draft.version, 1);

          // Unsupported language rejected.
          await expectLater(
            () => endpoints.contribution.createDraft(
              userSession,
              placeId: place.id,
              title: 'Bad Lang',
              originalContent: 'Body',
              originalLanguage: 'fr',
              proposedCategory: StoryCategory.history,
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'INVALID_INPUT',
              ),
            ),
          );

          // Another user cannot edit or view detail.
          await expectLater(
            () => endpoints.contribution.updateDraft(
              otherSession,
              draft.id!,
              expectedVersion: 1,
              title: 'Hijacked',
            ),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
            ),
          );
          await expectLater(
            () => endpoints.contribution.getContributionDetail(
              otherSession,
              draft.id!,
            ),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
            ),
          );

          // Valid update increments version.
          final updated = await endpoints.contribution.updateDraft(
            userSession,
            draft.id!,
            expectedVersion: 1,
            title: 'Old Banyan Tea Stall',
          );
          expect(updated.version, 2);
          expect(updated.title, 'Old Banyan Tea Stall');
          expect(updated.originalContent, 'Morning tea ritual.');

          // Stale version fails with CONFLICT.
          await expectLater(
            () => endpoints.contribution.updateDraft(
              userSession,
              draft.id!,
              expectedVersion: 1,
              title: 'Stale write',
            ),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'CONFLICT'),
            ),
          );

          // Submit transitions to submitted and locks further edits.
          final submitted = await endpoints.contribution.submitContribution(
            userSession,
            draft.id!,
            expectedVersion: 2,
          );
          expect(submitted.status, ContributionStatus.submitted);
          expect(submitted.submittedAt, isNotNull);

          await expectLater(
            () => endpoints.contribution.updateDraft(
              userSession,
              draft.id!,
              expectedVersion: submitted.version,
              title: 'After submit',
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'INVALID_STATE',
              ),
            ),
          );

          final myList = await endpoints.contribution.getMyContributions(
            userSession,
            limit: 10,
            offset: 0,
          );
          expect(myList.totalCount, 1);

          final otherList = await endpoints.contribution.getMyContributions(
            otherSession,
            limit: 10,
            offset: 0,
          );
          expect(otherList.totalCount, 0);
        },
      );

      test(
        'supports multiple evidence items, upload validation, private URLs, and removal',
        () async {
          final owner = await createAuthUser();
          final other = await createAuthUser();
          final moderator = await createAuthUser();
          final dbSession = sessionBuilder.build();
          await UserRole.db.insertRow(
            dbSession,
            UserRole(
              userId: moderator.id!,
              role: AppRole.moderator,
              createdAt: DateTime.now().toUtc(),
            ),
          );

          final ownerSession = authSessionFor(owner.id!);
          final otherSession = authSessionFor(other.id!);
          final modSession = authSessionFor(moderator.id!);
          final place = await insertPlace();

          final draft = await endpoints.contribution.createDraft(
            ownerSession,
            placeId: place.id,
            title: 'Archival Photo Story',
            originalContent: 'Details about the market lane.',
            originalLanguage: 'hi',
            proposedCategory: StoryCategory.history,
          );

          // Reject unsupported MIME and oversized file.
          await expectLater(
            () => endpoints.media.requestUpload(
              ownerSession,
              draft.id!,
              mediaType: MediaType.image,
              originalFilename: 'malware.exe',
              mimeType: 'application/octet-stream',
              byteSize: 1024,
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'UNSUPPORTED_MEDIA_TYPE',
              ),
            ),
          );
          await expectLater(
            () => endpoints.media.requestUpload(
              ownerSession,
              draft.id!,
              mediaType: MediaType.audio,
              originalFilename: 'huge.wav',
              mimeType: 'audio/wav',
              byteSize: maxAudioBytes + 1,
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'FILE_TOO_LARGE',
              ),
            ),
          );

          // Finalizing without uploading fails verification and marks failed.
          final unuploaded = await endpoints.media.requestUpload(
            ownerSession,
            draft.id!,
            mediaType: MediaType.document,
            originalFilename: 'missing.pdf',
            mimeType: 'application/pdf',
            byteSize: 128,
          );
          await expectLater(
            () => endpoints.media.finalizeUpload(
              ownerSession,
              unuploaded.mediaAsset.id!,
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'UPLOAD_VERIFICATION_FAILED',
              ),
            ),
          );

          // Valid uploaded image & document.
          final photo = await createUploadedAsset(
            ownerSession,
            draft.id!,
            mediaType: MediaType.image,
            filename: '../unsafe/lane.jpg',
            mimeType: 'image/jpeg',
            bytes: [1, 2, 3, 4],
          );
          expect(photo.uploadStatus, UploadStatus.uploaded);
          expect(photo.originalFilename, 'lane.jpg');
          expect(photo.storageId, 'private');

          final pdf = await createUploadedAsset(
            ownerSession,
            draft.id!,
            mediaType: MediaType.document,
            filename: 'gazetteer.pdf',
            mimeType: 'application/pdf',
            bytes: [5, 6, 7, 8, 9],
          );

          // Owner and moderator can get short-lived download URL; other cannot.
          final ownerUrl = await endpoints.media.getDownloadUrl(
            ownerSession,
            photo.id!,
          );
          expect(ownerUrl, isNotEmpty);

          final modUrl = await endpoints.media.getDownloadUrl(
            modSession,
            photo.id!,
          );
          expect(modUrl, isNotEmpty);

          await expectLater(
            () => endpoints.media.getDownloadUrl(otherSession, photo.id!),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
            ),
          );

          // Attach two evidence records (one linked to uploaded PDF).
          final ev1 = await endpoints.contributionEvidence.addEvidence(
            ownerSession,
            draft.id!,
            sourceType: EvidenceSourceType.book,
            title: 'Local History Monograph',
            authorOrPublisher: 'Demo Press',
            mediaAssetId: pdf.id,
          );
          final ev2 = await endpoints.contributionEvidence.addEvidence(
            ownerSession,
            draft.id!,
            sourceType: EvidenceSourceType.wikimedia,
            title: 'Wiki Reference',
            url: 'https://en.wikipedia.org/wiki/Example',
          );

          final detail = await endpoints.contribution.getContributionDetail(
            ownerSession,
            draft.id!,
          );
          expect(detail.evidence.length, 2);
          expect(detail.media.length, 3); // photo + pdf + failed pdf

          // Non-owner cannot remove evidence or media.
          await expectLater(
            () => endpoints.contributionEvidence.removeEvidence(
              otherSession,
              ev1.id!,
            ),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
            ),
          );
          await expectLater(
            () => endpoints.media.removeMedia(otherSession, photo.id!),
            throwsA(
              isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
            ),
          );

          expect(
            await endpoints.contributionEvidence.removeEvidence(
              ownerSession,
              ev2.id!,
            ),
            isTrue,
          );
          expect(
            await endpoints.media.removeMedia(ownerSession, photo.id!),
            isTrue,
          );
        },
      );

      test(
        'finalizeUpload rejects objects exceeding max size for media type and does not mark uploaded',
        () async {
          final owner = await createAuthUser();
          final ownerSession = authSessionFor(owner.id!);
          final place = await insertPlace();

          final draft = await endpoints.contribution.createDraft(
            ownerSession,
            placeId: place.id,
            title: 'Oversized Upload Check',
            originalContent: 'Testing post-upload size guard.',
            originalLanguage: 'en',
            proposedCategory: StoryCategory.community_story,
          );

          final ticket = await endpoints.media.requestUpload(
            ownerSession,
            draft.id!,
            mediaType: MediaType.image,
            originalFilename: 'big.jpg',
            mimeType: 'image/jpeg',
            byteSize: 100,
          );

          final oversized = Uint8List(maxImageBytes + 1);
          final session = ownerSession.build();
          await session.storage.storeFile(
            storageId: ticket.mediaAsset.storageId,
            path: ticket.mediaAsset.storagePath,
            byteData: ByteData.view(oversized.buffer),
          );
          await session.db.unsafeExecute(
            'UPDATE serverpod_cloud_storage SET verified = false '
            'WHERE "storageId" = @storageId AND path = @path',
            parameters: QueryParameters.named({
              'storageId': ticket.mediaAsset.storageId,
              'path': ticket.mediaAsset.storagePath,
            }),
          );

          await expectLater(
            () => endpoints.media.finalizeUpload(
              ownerSession,
              ticket.mediaAsset.id!,
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'FILE_TOO_LARGE',
              ),
            ),
          );

          final stored = await MediaAsset.db.findById(
            sessionBuilder.build(),
            ticket.mediaAsset.id!,
          );
          expect(stored, isNotNull);
          expect(stored!.uploadStatus, UploadStatus.failed);
          expect(
            await session.storage.fileExists(
              storageId: ticket.mediaAsset.storageId,
              path: ticket.mediaAsset.storagePath,
            ),
            isFalse,
          );
        },
      );

      test(
        'STT preserves originalContent, rawTranscript, and reviewedTranscript separately and handles failures',
        () async {
          final owner = await createAuthUser();
          final ownerSession = authSessionFor(owner.id!);
          final place = await insertPlace();

          final draft = await endpoints.contribution.createDraft(
            ownerSession,
            placeId: place.id,
            title: 'Voice Memory',
            originalContent: 'Contributor original note.',
            originalLanguage: 'kn',
            proposedCategory: StoryCategory.personal_memory,
          );

          final audio = await createUploadedAsset(
            ownerSession,
            draft.id!,
            mediaType: MediaType.audio,
            filename: 'memory.wav',
            mimeType: 'audio/wav',
            bytes: [82, 73, 70, 70, 1, 2, 3, 4],
          );

          // Failure case marks transcript failed without losing audio or draft.
          SpeechEndpoint.providerOverride = _FakeSttProvider(
            error: ApiException(
              code: 'EXTERNAL_SERVICE_ERROR',
              message: 'Simulated provider outage.',
            ),
          );
          await expectLater(
            () => endpoints.speech.transcribeContributionAudio(
              ownerSession,
              draft.id!,
              audio.id!,
            ),
            throwsA(
              isA<ApiException>().having(
                (e) => e.code,
                'code',
                'EXTERNAL_SERVICE_ERROR',
              ),
            ),
          );

          final afterFail = await endpoints.contribution.getContributionDetail(
            ownerSession,
            draft.id!,
          );
          expect(afterFail.transcripts.single.status, TranscriptStatus.failed);
          expect(afterFail.media.single.uploadStatus, UploadStatus.uploaded);
          expect(
            afterFail.contribution.originalContent,
            'Contributor original note.',
          );

          // Success case stores immutable rawTranscript and separate review.
          SpeechEndpoint.providerOverride = _FakeSttProvider(
            result: const SttResult(
              transcript: 'Raw STT text',
              detectedLanguageCode: 'kn-IN',
              requestId: 'req_test_1',
            ),
          );
          final transcript = await endpoints.speech.transcribeContributionAudio(
            ownerSession,
            draft.id!,
            audio.id!,
          );
          expect(transcript.status, TranscriptStatus.completed);
          expect(transcript.rawTranscript, 'Raw STT text');
          expect(transcript.reviewedTranscript, isNull);
          expect(transcript.detectedLanguageCode, 'kn-IN');
          expect(transcript.providerRequestId, 'req_test_1');

          final reviewed = await endpoints.speech.saveTranscriptReview(
            ownerSession,
            transcript.id!,
            'Contributor corrected text',
          );
          expect(reviewed.rawTranscript, 'Raw STT text');
          expect(reviewed.reviewedTranscript, 'Contributor corrected text');
          expect(reviewed.reviewedAt, isNotNull);

          final finalDetail = await endpoints.contribution
              .getContributionDetail(ownerSession, draft.id!);
          expect(
            finalDetail.contribution.originalContent,
            'Contributor original note.',
          );
        },
      );
    },
  );
}
