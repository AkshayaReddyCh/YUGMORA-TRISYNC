import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';

/// Authenticated endpoint for bookmarking and listing a user's saved stories.
class SavedStoryEndpoint extends Endpoint {
  static const int _minLimit = 1;
  static const int _maxLimit = 100;

  @override
  bool get requireLogin => true;

  /// Saves [storyId] for the authenticated user.
  ///
  /// Repeated calls for the same story are idempotent and do not create
  /// duplicate bookmarks.
  Future<SavedStory> saveStory(Session session, int storyId) async {
    final userId = requireAuthUserId(session);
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

    final existing = await SavedStory.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.storyId.equals(storyId),
    );
    if (existing != null) {
      return existing;
    }

    try {
      return await SavedStory.db.insertRow(
        session,
        SavedStory(
          userId: userId,
          storyId: storyId,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    } on DatabaseUniqueViolationException {
      final retry = await SavedStory.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId) & t.storyId.equals(storyId),
      );
      if (retry != null) {
        return retry;
      }
      rethrow;
    }
  }

  /// Removes [storyId] from the authenticated user's saved stories.
  ///
  /// Returns `true` if a bookmark was removed, or `false` if none existed.
  Future<bool> unsaveStory(Session session, int storyId) async {
    final userId = requireAuthUserId(session);
    if (storyId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'storyId must be a positive integer.',
      );
    }

    final deleted = await SavedStory.db.deleteWhere(
      session,
      where: (t) => t.userId.equals(userId) & t.storyId.equals(storyId),
    );
    return deleted.isNotEmpty;
  }

  /// Lists the authenticated user's saved stories ordered newest-first.
  Future<SavedStoryPage> listSavedStories(
    Session session, {
    int limit = 20,
    int offset = 0,
  }) async {
    final userId = requireAuthUserId(session);
    if (limit < _minLimit || limit > _maxLimit) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'limit must be between $_minLimit and $_maxLimit.',
      );
    }
    if (offset < 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'offset must be zero or greater.',
      );
    }

    final totalCount = await SavedStory.db.count(
      session,
      where: (t) => t.userId.equals(userId),
    );

    final bookmarks = await SavedStory.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.id.desc(),
      limit: limit,
      offset: offset,
    );

    final items = <SavedStoryItem>[];
    if (bookmarks.isNotEmpty) {
      final storyIds = bookmarks.map((b) => b.storyId).toSet();
      final stories = await Story.db.find(
        session,
        where: (t) => t.id.inSet(storyIds),
      );
      final storyById = {for (final s in stories) s.id!: s};
      for (final bookmark in bookmarks) {
        final story = storyById[bookmark.storyId];
        if (story != null) {
          items.add(SavedStoryItem(savedStory: bookmark, story: story));
        }
      }
    }

    return SavedStoryPage(
      items: items,
      totalCount: totalCount,
      limit: limit,
      offset: offset,
    );
  }
}
