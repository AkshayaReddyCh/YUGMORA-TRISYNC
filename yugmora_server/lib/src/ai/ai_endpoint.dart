import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../discovery/discovery_endpoint.dart';
import '../discovery/wikimedia_provider.dart';
import '../generated/protocol.dart';
import 'evon_llm_provider.dart';

/// Authenticated endpoint providing AI-assisted story summarization,
/// translation, and source-grounded place explanations via Gnani Evon LLM.
///
/// Strictly enforces:
/// - Only approved, published stories are accessible.
/// - Original story text, credibility labels, and provenance sources remain
///   unchanged.
/// - No autonomous tool calling or backend state mutations from model output.
class AiEndpoint extends Endpoint {
  static EvonLlmProvider? llmProviderOverride;
  static WikimediaProvider? wikimediaProviderOverride;

  static const EvonLlmProvider _defaultLlmProvider = GnaniEvonLlmProvider();
  static const WikimediaProvider _defaultWikimediaProvider =
      HttpWikimediaProvider();

  static const Map<String, String> _languageNames = {
    'en': 'English',
    'te': 'Telugu',
    'hi': 'Hindi',
    'mr': 'Marathi',
    'kn': 'Kannada',
  };

  @override
  bool get requireLogin => true;

  /// Generates an AI-assisted summary of an approved, published [Story],
  /// preserving its epistemic label, meaning, and provenance sources.
  Future<StorySummaryResponse> summarizeStory(
    Session session,
    int storyId, {
    String? languageCode,
  }) async {
    requireAuthUserId(session);
    final story = await _loadApprovedPublishedStory(session, storyId);
    final targetLang = normalizeAndValidateLanguage(
      languageCode ?? story.language,
    );
    final sources = await StorySource.db.find(
      session,
      where: (t) => t.storyId.equals(storyId),
      orderBy: (t) => t.id,
    );

    final sourceBlock = sources.isEmpty
        ? 'Attached sources: None.'
        : 'Attached sources:\n${sources.map((s) => '- ${s.title} (${s.sourceType.name}${s.url != null ? ', ${s.url}' : ''})').join('\n')}';

    final messages = [
      const LlmChatMessage(
        role: 'system',
        content:
            'You are a careful cultural-heritage summarizer for Jagathi. '
            'Summarize ONLY the provided story and its attached sources. '
            'Never invent new historical claims, dates, or citations. '
            'Explicitly respect the credibility label: if it is personal_memory, '
            'local_legend, or disputed, frame it accordingly and NEVER present it '
            'as verified historical fact.',
      ),
      LlmChatMessage(
        role: 'user',
        content:
            'Summarize this entry in ${_languageNames[targetLang]} ($targetLang) '
            'in 2-4 concise sentences.\n'
            'Category: ${story.category.name}\n'
            'Credibility label: ${story.credibilityLabel.name}\n'
            'Title: ${story.title}\n'
            'Content: ${story.content}\n'
            '$sourceBlock',
      ),
    ];

    final llm = llmProviderOverride ?? _defaultLlmProvider;
    final completion = await llm.completeChat(
      session: session,
      messages: messages,
      maxTokens: 320,
      temperature: 0.2,
      disableReasoning: true,
    );

    return StorySummaryResponse(
      storyId: storyId,
      languageCode: targetLang,
      credibilityLabel: story.credibilityLabel,
      category: story.category,
      summary: completion.content,
      sources: sources,
      model: completion.model,
      isAiAssisted: true,
    );
  }

  /// Translates an approved, published [Story] into [targetLanguage] without
  /// modifying the original stored [Story] record.
  Future<StoryTranslationResponse> translateStory(
    Session session,
    int storyId, {
    required String targetLanguage,
  }) async {
    requireAuthUserId(session);
    final story = await _loadApprovedPublishedStory(session, storyId);
    final normalizedTarget = normalizeAndValidateLanguage(targetLanguage);
    final sources = await StorySource.db.find(
      session,
      where: (t) => t.storyId.equals(storyId),
      orderBy: (t) => t.id,
    );

    final messages = [
      const LlmChatMessage(
        role: 'system',
        content:
            'You are a faithful translator for Jagathi cultural stories. '
            'Translate accurately into the requested language. Preserve proper '
            'names, locations, dates, and epistemic framing without altering '
            'claims or adding new facts. Respond strictly with valid JSON: '
            '{"title": "...", "content": "..."}.',
      ),
      LlmChatMessage(
        role: 'user',
        content:
            'Translate from ${story.language} to ${_languageNames[normalizedTarget]} ($normalizedTarget).\n'
            'Credibility label: ${story.credibilityLabel.name}\n'
            'Title: ${story.title}\n'
            'Content: ${story.content}',
      ),
    ];

    final llm = llmProviderOverride ?? _defaultLlmProvider;
    final completion = await llm.completeChat(
      session: session,
      messages: messages,
      maxTokens: 700,
      temperature: 0.1,
      disableReasoning: true,
    );

    final parsed = _parseTranslationJson(completion.content);

    return StoryTranslationResponse(
      storyId: storyId,
      sourceLanguage: story.language,
      targetLanguage: normalizedTarget,
      credibilityLabel: story.credibilityLabel,
      translatedTitle: parsed.$1,
      translatedContent: parsed.$2,
      sources: sources,
      model: completion.model,
      isAiAssisted: true,
    );
  }

  /// Explains a Jagathi [Place] using only approved Jagathi stories and
  /// optional Wikimedia reference context.
  Future<PlaceExplanationResponse> explainPlace(
    Session session,
    int placeId, {
    String? languageCode,
    String? wikimediaTitle,
    String? wikimediaLanguageCode,
  }) async {
    requireAuthUserId(session);
    if (placeId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'placeId must be a positive integer.',
      );
    }

    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Place with id $placeId was not found.',
      );
    }

    final targetLang = normalizeAndValidateLanguage(languageCode ?? 'en');
    final allStories = await Story.db.find(
      session,
      where: (t) => t.placeId.equals(placeId),
      orderBy: (t) => t.id,
      limit: 10,
    );

    // Filter out any story linked to a non-approved contribution.
    final publishedStories = <Story>[];
    for (final s in allStories) {
      final linked = await Contribution.db.findFirstRow(
        session,
        where: (t) => t.publishedStoryId.equals(s.id!),
      );
      if (linked == null || linked.status == ContributionStatus.approved) {
        publishedStories.add(s);
      }
    }

    WikimediaArticleSummary? wikiSummary;
    final trimmedWikiTitle = wikimediaTitle?.trim();
    if (trimmedWikiTitle != null && trimmedWikiTitle.isNotEmpty) {
      final wikiLang = normalizeAndValidateLanguage(
        wikimediaLanguageCode ?? targetLang,
      );
      final wiki =
          wikimediaProviderOverride ??
          DiscoveryEndpoint.wikimediaProviderOverride ??
          _defaultWikimediaProvider;
      wikiSummary = await wiki.getArticleSummary(
        session: session,
        title: trimmedWikiTitle,
        languageCode: wikiLang,
      );
    }

    if (publishedStories.isEmpty && wikiSummary == null) {
      return PlaceExplanationResponse(
        placeId: placeId,
        languageCode: targetLang,
        explanation:
            'Insufficient verified stories or reference context are currently available for ${place.name}.',
        usedStoryIds: const [],
        usedWikimediaTitles: const [],
        model: 'none',
        isAiAssisted: true,
      );
    }

    final contextBuffer = StringBuffer()
      ..writeln('Place: ${place.name} (${place.category}) — ${place.address}')
      ..writeln('Description: ${place.description}');

    if (publishedStories.isNotEmpty) {
      contextBuffer.writeln('\nJagathi Stories:');
      for (final s in publishedStories) {
        contextBuffer.writeln(
          '- [Story #${s.id}, ${s.category.name}, ${s.credibilityLabel.name}] '
          '${s.title}: ${s.content}',
        );
      }
    }
    if (wikiSummary != null) {
      contextBuffer.writeln(
        '\nExternal Wikimedia Reference (${wikiSummary.languageCode}, '
        '${wikiSummary.sourceUrl}, ${wikiSummary.licenseName}):\n'
        '${wikiSummary.title}: ${wikiSummary.extract}',
      );
    }

    final messages = [
      const LlmChatMessage(
        role: 'system',
        content:
            'You are a grounded place guide for Jagathi. Explain the place '
            'ONLY using the provided Jagathi stories and optional Wikimedia '
            'reference. Distinguish clearly between documented facts, personal '
            'memories, local legends, and external Wikipedia references. If '
            'information is missing or uncertain, say so explicitly and NEVER '
            'invent historical facts or URLs.',
      ),
      LlmChatMessage(
        role: 'user',
        content:
            'Write a clear, grounded explanation in ${_languageNames[targetLang]} ($targetLang) '
            'from this context:\n$contextBuffer',
      ),
    ];

    final llm = llmProviderOverride ?? _defaultLlmProvider;
    final completion = await llm.completeChat(
      session: session,
      messages: messages,
      maxTokens: 450,
      temperature: 0.2,
      disableReasoning: true,
    );

    return PlaceExplanationResponse(
      placeId: placeId,
      languageCode: targetLang,
      explanation: completion.content,
      usedStoryIds: publishedStories.map((s) => s.id!).toList(growable: false),
      usedWikimediaTitles: wikiSummary != null ? [wikiSummary.title] : const [],
      model: completion.model,
      isAiAssisted: true,
    );
  }

  Future<Story> _loadApprovedPublishedStory(
    Session session,
    int storyId,
  ) async {
    if (storyId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'storyId must be a positive integer.',
      );
    }
    final story = await Story.db.findById(session, storyId);
    if (story == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Story with id $storyId was not found.',
      );
    }
    final linked = await Contribution.db.findFirstRow(
      session,
      where: (t) => t.publishedStoryId.equals(storyId),
    );
    if (linked != null && linked.status != ContributionStatus.approved) {
      throw ApiException(
        code: 'FORBIDDEN',
        message: 'Only approved, published stories can be processed by AI.',
      );
    }
    return story;
  }

  (String, String) _parseTranslationJson(String raw) {
    var cleaned = raw.trim();
    if (cleaned.startsWith('```')) {
      cleaned = cleaned
          .replaceFirst(RegExp(r'^```[a-zA-Z]*\r?\n?'), '')
          .replaceFirst(RegExp(r'\r?\n?```$'), '')
          .trim();
    }

    try {
      final decoded = jsonDecode(cleaned);
      if (decoded is Map<String, dynamic>) {
        final title = decoded['title'];
        final content = decoded['content'];
        if (title is String &&
            title.trim().isNotEmpty &&
            content is String &&
            content.trim().isNotEmpty) {
          return (title.trim(), content.trim());
        }
      }
    } on FormatException {
      // Fall through to error below.
    }

    throw ApiException(
      code: 'EXTERNAL_SERVICE_ERROR',
      message: 'Translation response was not valid structured JSON.',
    );
  }
}
