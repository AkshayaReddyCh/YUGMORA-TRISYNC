import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';
import 'package:yugmora_server/src/ai/ai_endpoint.dart';
import 'package:yugmora_server/src/ai/evon_llm_provider.dart';
import 'package:yugmora_server/src/discovery/wikimedia_provider.dart';
import 'package:yugmora_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

class _FakeEvonProvider implements EvonLlmProvider {
  _FakeEvonProvider({this.content, this.error});

  final String? content;
  final Exception? error;
  List<LlmChatMessage>? lastMessages;
  bool? lastDisableReasoning;

  @override
  Future<LlmCompletionResult> completeChat({
    required Session session,
    required List<LlmChatMessage> messages,
    int maxTokens = 512,
    double temperature = 0.2,
    bool disableReasoning = true,
  }) async {
    lastMessages = messages;
    lastDisableReasoning = disableReasoning;
    if (error != null) throw error!;
    return LlmCompletionResult(
      content: content!,
      model: 'evon-v3.5',
      completionId: 'chatcmpl-test',
      totalTokens: 42,
    );
  }
}

class _FakeWikiForExplain implements WikimediaProvider {
  _FakeWikiForExplain(this.summary);

  final WikimediaArticleSummary summary;

  @override
  Future<WikimediaArticleSummary> getArticleSummary({
    required Session session,
    required String title,
    required String languageCode,
  }) async => summary;

  @override
  Future<List<WikimediaSearchHit>> searchArticles({
    required Session session,
    required String query,
    required String languageCode,
    required int limit,
  }) async => const [];
}

void main() {
  tearDown(() {
    AiEndpoint.llmProviderOverride = null;
    AiEndpoint.wikimediaProviderOverride = null;
  });

  withServerpod('Given Phase 4C Stage 2 Gnani Evon AI endpoints', (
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

    test('rejects unauthenticated access to all AI operations', () async {
      await expectLater(
        () => endpoints.ai.summarizeStory(sessionBuilder, 1),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.ai.translateStory(
          sessionBuilder,
          1,
          targetLanguage: 'hi',
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.ai.explainPlace(sessionBuilder, 1),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'summarizeStory preserves credibility labels, provenance, and original text',
      () async {
        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);
        final dbSession = sessionBuilder.build();
        final now = DateTime.now().toUtc();

        final place = await Place.db.insertRow(
          dbSession,
          Place(
            name: 'Banyan Square',
            description: 'Demo square',
            latitude: 17.44,
            longitude: 78.35,
            address: 'Demo Road',
            category: 'landmark',
            createdAt: now,
            updatedAt: now,
          ),
        );
        final story = await Story.db.insertRow(
          dbSession,
          Story(
            placeId: place.id!,
            title: 'Echoes of the Stepwell',
            content: 'Folklore says whispers carry across the water.',
            category: StoryCategory.local_legend,
            language: 'en',
            credibilityLabel: CredibilityLabel.local_legend,
            createdAt: now,
            updatedAt: now,
          ),
        );
        await StorySource.db.insertRow(
          dbSession,
          StorySource(
            storyId: story.id!,
            sourceType: EvidenceSourceType.oral_interview,
            title: 'Neighbourhood Elder Recording',
            createdAt: now,
          ),
        );

        final fake = _FakeEvonProvider(
          content:
              'According to local legend, whispers carry across the water.',
        );
        AiEndpoint.llmProviderOverride = fake;

        final res = await endpoints.ai.summarizeStory(
          userSession,
          story.id!,
          languageCode: 'en',
        );
        expect(res.storyId, story.id);
        expect(res.credibilityLabel, CredibilityLabel.local_legend);
        expect(res.category, StoryCategory.local_legend);
        expect(res.sources.single.title, 'Neighbourhood Elder Recording');
        expect(res.isAiAssisted, isTrue);
        expect(res.model, 'evon-v3.5');
        expect(fake.lastDisableReasoning, isTrue);
        expect(fake.lastMessages!.last.content, contains('local_legend'));

        // Original story remains untouched.
        final stored = await Story.db.findById(dbSession, story.id!);
        expect(
          stored!.content,
          'Folklore says whispers carry across the water.',
        );
      },
    );

    test(
      'translateStory validates languages, keeps original untouched, and parses JSON',
      () async {
        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);
        final dbSession = sessionBuilder.build();
        final now = DateTime.now().toUtc();

        final place = await Place.db.insertRow(
          dbSession,
          Place(
            name: 'Market Gate',
            description: 'Demo gate',
            latitude: 17.44,
            longitude: 78.35,
            address: 'Demo',
            category: 'landmark',
            createdAt: now,
            updatedAt: now,
          ),
        );
        final story = await Story.db.insertRow(
          dbSession,
          Story(
            placeId: place.id!,
            title: 'Market Bell',
            content: 'Rung at dusk since 1960.',
            category: StoryCategory.community_story,
            language: 'en',
            credibilityLabel: CredibilityLabel.community_corroborated,
            createdAt: now,
            updatedAt: now,
          ),
        );

        // Unsupported language rejected.
        await expectLater(
          () => endpoints.ai.translateStory(
            userSession,
            story.id!,
            targetLanguage: 'fr',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'INVALID_INPUT'),
          ),
        );

        AiEndpoint.llmProviderOverride = _FakeEvonProvider(
          content:
              '{"title":"मार्केट बेल","content":"1960 से शाम को बजाया जाता है।"}',
        );

        final translated = await endpoints.ai.translateStory(
          userSession,
          story.id!,
          targetLanguage: 'hi',
        );
        expect(translated.targetLanguage, 'hi');
        expect(translated.translatedTitle, 'मार्केट बेल');
        expect(
          translated.credibilityLabel,
          CredibilityLabel.community_corroborated,
        );
        expect(translated.isAiAssisted, isTrue);

        // Original English story remains untouched.
        final stored = await Story.db.findById(dbSession, story.id!);
        expect(stored!.title, 'Market Bell');
        expect(stored.language, 'en');

        // Malformed JSON response throws EXTERNAL_SERVICE_ERROR.
        AiEndpoint.llmProviderOverride = _FakeEvonProvider(content: 'not json');
        await expectLater(
          () => endpoints.ai.translateStory(
            userSession,
            story.id!,
            targetLanguage: 'te',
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
      'rejects unpublished stories and handles missing API key & provider failures',
      () async {
        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);
        final dbSession = sessionBuilder.build();
        final now = DateTime.now().toUtc();

        final place = await Place.db.insertRow(
          dbSession,
          Place(
            name: 'Private Lane',
            description: 'Demo',
            latitude: 17.44,
            longitude: 78.35,
            address: 'Demo',
            category: 'landmark',
            createdAt: now,
            updatedAt: now,
          ),
        );
        final unapprovedStory = await Story.db.insertRow(
          dbSession,
          Story(
            placeId: place.id!,
            title: 'Pending Story',
            content: 'Private pending content.',
            category: StoryCategory.personal_memory,
            language: 'en',
            credibilityLabel: CredibilityLabel.pending_review,
            createdAt: now,
            updatedAt: now,
          ),
        );
        await Contribution.db.insertRow(
          dbSession,
          Contribution(
            contributorUserId: user.id!,
            placeId: place.id,
            title: 'Pending Story',
            originalContent: 'Private pending content.',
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
          () => endpoints.ai.summarizeStory(userSession, unapprovedStory.id!),
          throwsA(
            isA<ApiException>().having((e) => e.code, 'code', 'FORBIDDEN'),
          ),
        );

        // Missing API key throws AI_NOT_CONFIGURED.
        final session = userSession.build();
        session.passwords.remove('gnaniApiKey');
        const realProvider = GnaniEvonLlmProvider();
        await expectLater(
          () => realProvider.completeChat(
            session: session,
            messages: const [LlmChatMessage(role: 'user', content: 'Hi')],
          ),
          throwsA(
            isA<ApiException>().having(
              (e) => e.code,
              'code',
              'AI_NOT_CONFIGURED',
            ),
          ),
        );

        // Provider auth failure propagates cleanly.
        final published = await Story.db.insertRow(
          dbSession,
          Story(
            placeId: place.id!,
            title: 'Published Story',
            content: 'Public content.',
            category: StoryCategory.living_culture,
            language: 'en',
            credibilityLabel: CredibilityLabel.community_corroborated,
            createdAt: now,
            updatedAt: now,
          ),
        );
        AiEndpoint.llmProviderOverride = _FakeEvonProvider(
          error: ApiException(
            code: 'EXTERNAL_AUTH_ERROR',
            message: 'Gnani Evon LLM authentication failed.',
          ),
        );
        await expectLater(
          () => endpoints.ai.summarizeStory(userSession, published.id!),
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
      'explainPlace grounds output in approved stories and Wikimedia without inventing facts',
      () async {
        final user = await createAuthUser();
        final userSession = authSessionFor(user.id!);
        final dbSession = sessionBuilder.build();
        final now = DateTime.now().toUtc();

        final emptyPlace = await Place.db.insertRow(
          dbSession,
          Place(
            name: 'Quiet Corner',
            description: 'No stories yet.',
            latitude: 17.44,
            longitude: 78.35,
            address: 'Demo',
            category: 'street',
            createdAt: now,
            updatedAt: now,
          ),
        );

        // Place with no stories and no wiki does NOT call LLM to invent facts.
        final emptyExplanation = await endpoints.ai.explainPlace(
          userSession,
          emptyPlace.id!,
        );
        expect(emptyExplanation.usedStoryIds, isEmpty);
        expect(emptyExplanation.model, 'none');
        expect(emptyExplanation.explanation, contains('Insufficient'));

        final story = await Story.db.insertRow(
          dbSession,
          Story(
            placeId: emptyPlace.id!,
            title: 'Old Chai Shop',
            content: 'Known for saffron tea.',
            category: StoryCategory.living_culture,
            language: 'en',
            credibilityLabel: CredibilityLabel.community_corroborated,
            createdAt: now,
            updatedAt: now,
          ),
        );

        AiEndpoint.wikimediaProviderOverride = _FakeWikiForExplain(
          WikimediaArticleSummary(
            title: 'Hyderabad',
            languageCode: 'en',
            extract: 'Capital city of Telangana.',
            sourceUrl: 'https://en.wikipedia.org/wiki/Hyderabad',
            attribution: 'Wikipedia / Wikimedia Foundation',
            licenseName: 'CC BY-SA 4.0',
            licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0/',
            isExternalReferenceOnly: true,
          ),
        );
        AiEndpoint.llmProviderOverride = _FakeEvonProvider(
          content:
              'Grounded explanation combining Jagathi story and Wikimedia.',
        );

        final explained = await endpoints.ai.explainPlace(
          userSession,
          emptyPlace.id!,
          languageCode: 'en',
          wikimediaTitle: 'Hyderabad',
        );
        expect(explained.usedStoryIds, [story.id]);
        expect(explained.usedWikimediaTitles, ['Hyderabad']);
        expect(explained.isAiAssisted, isTrue);
      },
    );
  });
}
