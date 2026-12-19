import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../users/role_service.dart';
import 'contribution_constants.dart';

/// Authenticated endpoint for creating, editing, submitting, and viewing
/// community contributions.
///
/// Any authenticated user may create and manage their own contributions.
class ContributionEndpoint extends Endpoint {
  static const int _minLimit = 1;
  static const int _maxLimit = 100;
  static const int _maxTitleLength = 200;
  static const int _maxContentLength = 20000;

  @override
  bool get requireLogin => true;

  /// Creates a new draft contribution owned by the authenticated caller.
  Future<Contribution> createDraft(
    Session session, {
    int? placeId,
    String? proposedPlaceName,
    double? proposedLatitude,
    double? proposedLongitude,
    String? proposedAddress,
    required String title,
    required String originalContent,
    required String originalLanguage,
    required StoryCategory proposedCategory,
  }) async {
    final userId = requireAuthUserId(session);
    final normalizedLanguage = normalizeAndValidateLanguage(originalLanguage);
    final trimmedTitle = _validateTitle(title);
    final trimmedContent = _validateContent(originalContent, allowEmpty: true);

    await _validatePlaceReference(
      session,
      placeId: placeId,
      proposedPlaceName: proposedPlaceName,
      proposedLatitude: proposedLatitude,
      proposedLongitude: proposedLongitude,
    );

    final now = DateTime.now().toUtc();
    return Contribution.db.insertRow(
      session,
      Contribution(
        contributorUserId: userId,
        placeId: placeId,
        proposedPlaceName: _trimOrNull(proposedPlaceName),
        proposedLatitude: proposedLatitude,
        proposedLongitude: proposedLongitude,
        proposedAddress: _trimOrNull(proposedAddress),
        title: trimmedTitle,
        originalContent: trimmedContent,
        originalLanguage: normalizedLanguage,
        proposedCategory: proposedCategory,
        status: ContributionStatus.draft,
        publishedStoryId: null,
        version: 1,
        submittedAt: null,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Partially updates an editable draft using optimistic concurrency control.
  ///
  /// Throws `ApiException(code: 'CONFLICT')` when [expectedVersion] does not
  /// match the stored version.
  Future<Contribution> updateDraft(
    Session session,
    int contributionId, {
    required int expectedVersion,
    int? placeId,
    String? proposedPlaceName,
    double? proposedLatitude,
    double? proposedLongitude,
    String? proposedAddress,
    String? title,
    String? originalContent,
    String? originalLanguage,
    StoryCategory? proposedCategory,
  }) async {
    final userId = requireAuthUserId(session);
    final existing = await _loadOwnedEditableContribution(
      session,
      contributionId: contributionId,
      userId: userId,
    );

    if (existing.version != expectedVersion) {
      throw ApiException(
        code: 'CONFLICT',
        message:
            'Contribution was modified by another request. '
            'Expected version $expectedVersion, found ${existing.version}.',
      );
    }

    final nextTitle = title != null ? _validateTitle(title) : existing.title;
    final nextContent = originalContent != null
        ? _validateContent(originalContent, allowEmpty: true)
        : existing.originalContent;
    final nextLanguage = originalLanguage != null
        ? normalizeAndValidateLanguage(originalLanguage)
        : existing.originalLanguage;
    final nextPlaceId = placeId ?? existing.placeId;
    final nextProposedName = proposedPlaceName != null
        ? _trimOrNull(proposedPlaceName)
        : existing.proposedPlaceName;
    final nextProposedLat = proposedLatitude ?? existing.proposedLatitude;
    final nextProposedLon = proposedLongitude ?? existing.proposedLongitude;
    final nextProposedAddress = proposedAddress != null
        ? _trimOrNull(proposedAddress)
        : existing.proposedAddress;
    final nextCategory = proposedCategory ?? existing.proposedCategory;

    await _validatePlaceReference(
      session,
      placeId: nextPlaceId,
      proposedPlaceName: nextProposedName,
      proposedLatitude: nextProposedLat,
      proposedLongitude: nextProposedLon,
    );

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final updatedRows = await Contribution.db.updateWhere(
        session,
        columnValues: (t) => [
          t.placeId(nextPlaceId),
          t.proposedPlaceName(nextProposedName),
          t.proposedLatitude(nextProposedLat),
          t.proposedLongitude(nextProposedLon),
          t.proposedAddress(nextProposedAddress),
          t.title(nextTitle),
          t.originalContent(nextContent),
          t.originalLanguage(nextLanguage),
          t.proposedCategory(nextCategory),
          t.version(existing.version + 1),
          t.updatedAt(now),
        ],
        where: (t) =>
            t.id.equals(contributionId) &
            t.contributorUserId.equals(userId) &
            t.version.equals(expectedVersion),
        transaction: transaction,
      );

      if (updatedRows.isEmpty) {
        throw ApiException(
          code: 'CONFLICT',
          message:
              'Contribution was modified concurrently. Please reload and retry.',
        );
      }

      return updatedRows.first;
    });
  }

  /// Submits an editable draft for review using optimistic concurrency.
  ///
  /// Requires either non-empty `originalContent` or at least one completed
  /// transcript linked to this contribution.
  Future<Contribution> submitContribution(
    Session session,
    int contributionId, {
    required int expectedVersion,
  }) async {
    final userId = requireAuthUserId(session);
    final existing = await _loadOwnedEditableContribution(
      session,
      contributionId: contributionId,
      userId: userId,
    );

    if (existing.version != expectedVersion) {
      throw ApiException(
        code: 'CONFLICT',
        message:
            'Contribution was modified by another request. '
            'Expected version $expectedVersion, found ${existing.version}.',
      );
    }

    if (existing.originalContent.trim().isEmpty) {
      final completedTranscript = await ContributionTranscript.db.findFirstRow(
        session,
        where: (t) =>
            t.contributionId.equals(contributionId) &
            t.status.equals(TranscriptStatus.completed),
      );
      if (completedTranscript == null) {
        throw ApiException(
          code: 'INVALID_INPUT',
          message:
              'Provide original text content or a completed audio transcript before submitting.',
        );
      }
    }

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final updatedRows = await Contribution.db.updateWhere(
        session,
        columnValues: (t) => [
          t.status(ContributionStatus.submitted),
          t.submittedAt(now),
          t.version(existing.version + 1),
          t.updatedAt(now),
        ],
        where: (t) =>
            t.id.equals(contributionId) &
            t.contributorUserId.equals(userId) &
            t.version.equals(expectedVersion),
        transaction: transaction,
      );

      if (updatedRows.isEmpty) {
        throw ApiException(
          code: 'CONFLICT',
          message:
              'Contribution was modified concurrently. Please reload and retry.',
        );
      }

      return updatedRows.first;
    });
  }

  /// Lists the authenticated user's own contributions with pagination.
  Future<ContributionPage> getMyContributions(
    Session session, {
    int limit = 20,
    int offset = 0,
    ContributionStatus? status,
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

    Expression whereExpr = Contribution.t.contributorUserId.equals(userId);
    if (status != null) {
      whereExpr = whereExpr & Contribution.t.status.equals(status);
    }

    final totalCount = await Contribution.db.count(
      session,
      where: (_) => whereExpr,
    );
    final items = await Contribution.db.find(
      session,
      where: (_) => whereExpr,
      orderBy: (t) => t.id.desc(),
      limit: limit,
      offset: offset,
    );

    return ContributionPage(
      items: items,
      totalCount: totalCount,
      limit: limit,
      offset: offset,
    );
  }

  /// Returns a contribution with its evidence, media, and transcripts.
  ///
  /// Accessible only to the contributor or a user with `moderator`/`admin` role.
  Future<ContributionDetail> getContributionDetail(
    Session session,
    int contributionId,
  ) async {
    final userId = requireAuthUserId(session);
    if (contributionId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'contributionId must be a positive integer.',
      );
    }

    final contribution = await Contribution.db.findById(
      session,
      contributionId,
    );
    if (contribution == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Contribution with id $contributionId was not found.',
      );
    }

    if (contribution.contributorUserId != userId) {
      final isModerator = await userHasRole(session, userId, AppRole.moderator);
      final isAdmin = await userHasRole(session, userId, AppRole.admin);
      if (!isModerator && !isAdmin) {
        throw ApiException(
          code: 'FORBIDDEN',
          message: 'You do not have permission to view this contribution.',
        );
      }
    }

    final evidence = await ContributionEvidence.db.find(
      session,
      where: (t) => t.contributionId.equals(contributionId),
      orderBy: (t) => t.id,
    );
    final media = await MediaAsset.db.find(
      session,
      where: (t) =>
          t.contributionId.equals(contributionId) &
          t.uploadStatus.notEquals(UploadStatus.deleted),
      orderBy: (t) => t.id,
    );
    final transcripts = await ContributionTranscript.db.find(
      session,
      where: (t) => t.contributionId.equals(contributionId),
      orderBy: (t) => t.id,
    );

    return ContributionDetail(
      contribution: contribution,
      evidence: evidence,
      media: media,
      transcripts: transcripts,
    );
  }

  Future<Contribution> _loadOwnedEditableContribution(
    Session session, {
    required int contributionId,
    required UuidValue userId,
  }) async {
    if (contributionId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'contributionId must be a positive integer.',
      );
    }
    final contribution = await Contribution.db.findById(
      session,
      contributionId,
    );
    if (contribution == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Contribution with id $contributionId was not found.',
      );
    }
    if (contribution.contributorUserId != userId) {
      throw ApiException(
        code: 'FORBIDDEN',
        message: 'You do not have permission to modify this contribution.',
      );
    }
    if (!isContributionEditable(contribution.status)) {
      throw ApiException(
        code: 'INVALID_STATE',
        message:
            'Contribution in status "${contribution.status.name}" cannot be modified.',
      );
    }
    return contribution;
  }

  String _validateTitle(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'title must not be empty.',
      );
    }
    if (trimmed.length > _maxTitleLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'title must be at most $_maxTitleLength characters.',
      );
    }
    return trimmed;
  }

  String _validateContent(String content, {required bool allowEmpty}) {
    final trimmed = content.trim();
    if (!allowEmpty && trimmed.isEmpty) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'originalContent must not be empty.',
      );
    }
    if (trimmed.length > _maxContentLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'originalContent must be at most $_maxContentLength characters.',
      );
    }
    return trimmed;
  }

  Future<void> _validatePlaceReference(
    Session session, {
    required int? placeId,
    required String? proposedPlaceName,
    required double? proposedLatitude,
    required double? proposedLongitude,
  }) async {
    if (placeId != null) {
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
      return;
    }

    final hasName =
        proposedPlaceName != null && proposedPlaceName.trim().isNotEmpty;
    final hasLat = proposedLatitude != null;
    final hasLon = proposedLongitude != null;

    if (!hasName && !hasLat && !hasLon) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'Provide either an existing placeId or a proposed place name and coordinates.',
      );
    }
    if (hasLat != hasLon) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'proposedLatitude and proposedLongitude must be provided together.',
      );
    }
    if (hasLat) {
      if (proposedLatitude < -90.0 ||
          proposedLatitude > 90.0 ||
          proposedLatitude.isNaN) {
        throw ApiException(
          code: 'INVALID_INPUT',
          message: 'proposedLatitude must be between -90 and 90.',
        );
      }
      if (proposedLongitude! < -180.0 ||
          proposedLongitude > 180.0 ||
          proposedLongitude.isNaN) {
        throw ApiException(
          code: 'INVALID_INPUT',
          message: 'proposedLongitude must be between -180 and 180.',
        );
      }
    }
  }

  String? _trimOrNull(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
