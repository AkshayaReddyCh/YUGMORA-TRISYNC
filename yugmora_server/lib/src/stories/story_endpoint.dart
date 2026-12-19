import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Endpoints for retrieving stories associated with places in Yugmora.
class StoryEndpoint extends Endpoint {
  static const int _minLimit = 1;
  static const int _maxLimit = 100;

  /// Retrieves stories for a given [placeId] with pagination and optional
  /// [category] filtering.
  Future<StoryPage> getStoriesForPlace(
    Session session,
    int placeId, {
    int limit = 20,
    int offset = 0,
    StoryCategory? category,
  }) async {
    if (placeId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'placeId must be a positive integer.',
      );
    }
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

    final place = await Place.db.findById(session, placeId);
    if (place == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Place with id $placeId was not found.',
      );
    }

    Expression whereExpr = Story.t.placeId.equals(placeId);
    if (category != null) {
      whereExpr = whereExpr & Story.t.category.equals(category);
    }

    final totalCount = await Story.db.count(
      session,
      where: (_) => whereExpr,
    );

    final items = await Story.db.find(
      session,
      where: (_) => whereExpr,
      orderBy: (t) => t.id,
      limit: limit,
      offset: offset,
    );

    return StoryPage(
      items: items,
      totalCount: totalCount,
      limit: limit,
      offset: offset,
    );
  }

  /// Retrieves a single story by its [storyId].
  ///
  /// Throws [ApiException] with `INVALID_INPUT` for non-positive IDs and
  /// `NOT_FOUND` when no matching story exists.
  Future<Story> getStoryDetails(Session session, int storyId) async {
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

    return story;
  }
}
