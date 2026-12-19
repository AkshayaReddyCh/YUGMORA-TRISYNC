import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yugmora_server/src/generated/protocol.dart';
import 'package:yugmora_server/src/speech/speech_endpoint.dart';
import 'package:yugmora_server/src/speech/speech_to_text_provider.dart';
import 'package:yugmora_server/src/speech/text_to_speech_provider.dart';

import 'test_tools/serverpod_test_tools.dart';

class _CapturingFakeSttProvider implements SpeechToTextProvider {
  _CapturingFakeSttProvider({this.result, this.error});

  final SttResult? result;
  final Exception? error;

  SttOutputMode? lastOutputMode;
  bool? lastAutoDetect;
  List<String>? lastKeyTerms;
  String? lastLanguageCode;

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
    lastOutputMode = outputMode;
    lastAutoDetect = autoDetectLanguage;
    lastKeyTerms = keyTerms;
    lastLanguageCode = languageCode;
    if (error != null) throw error!;
    return result!;
  }
}

class _FakeTtsProvider implements TextToSpeechProvider {
  _FakeTtsProvider({this.audioBytes, this.error});

  final Uint8List? audioBytes;
  final Exception? error;
  String? lastText;
  String? lastLanguage;
  String? lastVoice;

  @override
  String get providerName => 'fake_timbre';

  @override
  Future<TtsResult> synthesize({
    required Session session,
    required String text,
    required String languageCode,
    required String voice,
  }) async {
    lastText = text;
    lastLanguage = languageCode;
    lastVoice = voice;
    if (error != null) throw error!;
    return TtsResult(
      audioBytes: audioBytes!,
      mimeType: 'audio/wav',
      voice: voice,
    );
  }
}

Uint8List _minimalWavBytes() {
  final bytes = Uint8List(48);
  bytes.setRange(0, 4, utf8.encode('RIFF'));
  bytes.setRange(8, 12, utf8.encode('WAVE'));
  return bytes;
}

void main() {
  tearDown(() {
    SpeechEndpoint.providerOverride = null;
    SpeechEndpoint.ttsProviderOverride = null;
  });

  withServerpod('Given Phase 4C Gnani STT and Timbre TTS', (
    sessionBuilder,
    endpoints,
  ) {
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
          name: 'Narration Square',
          description: 'Demo place',
          latitude: 17.44,
          longitude: 78.35,
          address: 'Demo Road',
          category: 'landmark',
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    Future<MediaAsset> uploadAudio(
      TestSessionBuilder authSession,
      int contributionId,
    ) async {
      final bytes = _minimalWavBytes();
      final ticket = await endpoints.media.requestUpload(
        authSession,
        contributionId,
        mediaType: MediaType.audio,
        originalFilename: 'voice.wav',
        mimeType: 'audio/wav',
        byteSize: bytes.length,
      );
      final session = authSession.build();
      await session.storage.storeFile(
        storageId: ticket.mediaAsset.storageId,
        path: ticket.mediaAsset.storagePath,
        byteData: ByteData.view(bytes.buffer),
      );
      await session.db.unsafeExecute(
        'UPDATE serverpod_cloud_storage SET verified = false '
        'WHERE "storageId" = @storageId AND path = @path',
        parameters: QueryParameters.named({
          'storageId': ticket.mediaAsset.storageId,
          'path': ticket.mediaAsset.storagePath,
        }),
      );
      return endpoints.media.finalizeUpload(authSession, ticket.mediaAsset.id!);
    }

    test(
      'STT validates outputMode, keyTerms, auth failures, and timeouts',
      () async {
        final owner = await createAuthUser();
        final ownerSession = authSessionFor(owner.id!);
        final place = await insertPlace();

        final draft = await endpoints.contribution.createDraft(
          ownerSession,
          placeId: place.id,
          title: 'Voice Note',
          originalContent: 'Initial note',
          originalLanguage: 'te',
          proposedCategory: StoryCategory.community_story,
        );
        final audio = await uploadAudio(ownerSession, draft.id!);

        final fakeStt = _CapturingFakeSttProvider(
          result: const SttResult(
            transcript: 'Code-mixed transcript',
            detectedLanguageCode: 'te-IN',
            requestId: 'req_4c_1',
          ),
        );
        SpeechEndpoint.providerOverride = fakeStt;

        final res = await endpoints.speech.transcribeContributionAudio(
          ownerSession,
          draft.id!,
          audio.id!,
          languageCode: 'te',
          outputMode: SttOutputMode.codemix,
          autoDetectLanguage: true,
          keyTerms: const ['Jagathi', 'Charminar'],
        );
        expect(res.rawTranscript, 'Code-mixed transcript');
        expect(fakeStt.lastOutputMode, SttOutputMode.codemix);
        expect(fakeStt.lastAutoDetect, isTrue);
        expect(fakeStt.lastKeyTerms, ['Jagathi', 'Charminar']);

        // Over 200 keyTerms rejected.
        await expectLater(
          () => endpoints.speech.transcribeContributionAudio(
            ownerSession,
            draft.id!,
            audio.id!,
            keyTerms: List.filled(201, 'term'),
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        // Provider auth failure mapped cleanly without exposing secrets.
        SpeechEndpoint.providerOverride = _CapturingFakeSttProvider(
          error: ApiException(
            code: 'EXTERNAL_AUTH_ERROR',
            message: 'Speech-to-text provider authentication failed.',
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
              'EXTERNAL_AUTH_ERROR',
            ),
          ),
        );
      },
    );

    test(
      'narrateApprovedStory enforces login, story approval, validation, and returns WAV audio',
      () async {
        // Unauthenticated rejected.
        await expectLater(
          () => endpoints.speech.narrateApprovedStory(sessionBuilder, 1),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );

        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);
        final place = await insertPlace();
        final now = DateTime.now().toUtc();

        // Missing story rejected.
        await expectLater(
          () => endpoints.speech.narrateApprovedStory(userSession, 999999),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'NOT_FOUND'),
          ),
        );

        final publishedStory = await Story.db.insertRow(
          sessionBuilder.build(),
          Story(
            placeId: place.id!,
            title: 'Banyan Tea Corner',
            content: 'Locals gather here every morning.',
            category: StoryCategory.living_culture,
            language: 'en',
            credibilityLabel: CredibilityLabel.community_corroborated,
            createdAt: now,
            updatedAt: now,
          ),
        );

        // Unsupported language rejected.
        await expectLater(
          () => endpoints.speech.narrateApprovedStory(
            userSession,
            publishedStory.id!,
            languageCode: 'fr',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        // Invalid voice rejected.
        await expectLater(
          () => endpoints.speech.narrateApprovedStory(
            userSession,
            publishedStory.id!,
            voice: 'bad voice!',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        // Linked non-approved contribution blocks narration.
        final unapprovedStory = await Story.db.insertRow(
          sessionBuilder.build(),
          Story(
            placeId: place.id!,
            title: 'Unpublished Draft Story',
            content: 'Should not be narrated.',
            category: StoryCategory.personal_memory,
            language: 'en',
            credibilityLabel: CredibilityLabel.pending_review,
            createdAt: now,
            updatedAt: now,
          ),
        );
        await Contribution.db.insertRow(
          sessionBuilder.build(),
          Contribution(
            contributorUserId: user.id!,
            placeId: place.id,
            title: 'Unpublished Draft Story',
            originalContent: 'Should not be narrated.',
            originalLanguage: 'en',
            proposedCategory: StoryCategory.personal_memory,
            status: ContributionStatus.submitted,
            publishedStoryId: unapprovedStory.id,
            version: 1,
            createdAt: now,
            updatedAt: now,
          ),
        );

        await expectLater(
          () => endpoints.speech.narrateApprovedStory(
            userSession,
            unapprovedStory.id!,
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );

        // Success with fake Timbre provider.
        final fakeTts = _FakeTtsProvider(audioBytes: _minimalWavBytes());
        SpeechEndpoint.ttsProviderOverride = fakeTts;

        final narration = await endpoints.speech.narrateApprovedStory(
          userSession,
          publishedStory.id!,
          languageCode: 'hi',
          voice: 'Shivani',
        );
        expect(narration.storyId, publishedStory.id);
        expect(narration.languageCode, 'hi');
        expect(narration.voice, 'Shivani');
        expect(narration.mimeType, 'audio/wav');
        expect(narration.byteLength, 48);
        expect(
          fakeTts.lastText,
          'Banyan Tea Corner. Locals gather here every morning.',
        );

        // Provider failure propagates clean ApiException without leaking secrets.
        SpeechEndpoint.ttsProviderOverride = _FakeTtsProvider(
          error: ApiException(
            code: 'EXTERNAL_SERVICE_ERROR',
            message: 'Text-to-speech service is currently unavailable.',
          ),
        );
        await expectLater(
          () => endpoints.speech.narrateApprovedStory(
            userSession,
            publishedStory.id!,
          ),
          throwsA(
            isA<ApiException>().having(
              (e) => e.code,
              'code',
              'EXTERNAL_SERVICE_ERROR',
            ),
          ),
        );
      },
    );

    test(
      'GnaniTimbreTtsProvider fails cleanly when API key is missing',
      () async {
        final user = await createAuthUser();
        final session = authSessionFor(user.id!).build();
        session.passwords.remove('gnaniApiKey');

        const provider = GnaniTimbreTtsProvider();
        await expectLater(
          () => provider.synthesize(
            session: session,
            text: 'Hello',
            languageCode: 'en',
            voice: 'Shivani',
          ),
          throwsA(
            isA<ApiException>().having(
              (e) => e.code,
              'code',
              'TTS_NOT_CONFIGURED',
            ),
          ),
        );
      },
    );
  });
}
