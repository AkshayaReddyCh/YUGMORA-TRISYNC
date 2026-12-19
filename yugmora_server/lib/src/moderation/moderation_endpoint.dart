import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';
import '../users/role_service.dart';

/// Authenticated endpoint for moderating and verifying community contributions.
///
/// All queue, review, and decision operations require `AppRole.moderator` or
/// `AppRole.admin` verified directly against PostgreSQL `user_roles`.
/// Contributors are blocked from moderating their own submissions.
class ModerationEndpoint extends Endpoint {
  static const int _minLimit = 1;
  static const int _maxLimit = 100;
  static const int _maxReasonLength = 2000;

  @override
  bool get requireLogin => true;

  /// Lists contributions awaiting moderation (`status == submitted`), ordered
  /// oldest-first for FIFO review.
  Future<ContributionPage> listPendingContributions(
    Session session, {
    int limit = 20,
    int offset = 0,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireModeratorOrAdmin(session, userId);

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

    final totalCount = await Contribution.db.count(
      session,
      where: (t) => t.status.equals(ContributionStatus.submitted),
    );
    final items = await Contribution.db.find(
      session,
      where: (t) => t.status.equals(ContributionStatus.submitted),
      orderBy: (t) => t.id,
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

  /// Retrieves a contribution along with its evidence, media, and transcripts
  /// for moderator review.
  Future<ContributionDetail> getContributionForReview(
    Session session,
    int contributionId,
  ) async {
    final userId = requireAuthUserId(session);
    await _requireModeratorOrAdmin(session, userId);
    final contribution = await _loadContribution(session, contributionId);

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

  /// Approves a `submitted` contribution, assigns an explicit
  /// [credibilityLabel], publishes a [Story] (preserving the original
  /// contribution untouched), and records an immutable [ModerationRecord].
  ///
  /// Assigning [CredibilityLabel.documented_history] requires at least one
  /// attached [ContributionEvidence] record.
  Future<ModerationDecisionResult> approveContribution(
    Session session,
    int contributionId, {
    required int expectedVersion,
    required CredibilityLabel credibilityLabel,
    String? reason,
  }) async {
    final moderatorId = requireAuthUserId(session);
    await _requireModeratorOrAdmin(session, moderatorId);

    if (credibilityLabel == CredibilityLabel.pending_review) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'Approved contributions must be assigned a final credibility classification.',
      );
    }

    final normalizedReason = _trimOrNull(reason);
    if (normalizedReason != null &&
        normalizedReason.length > _maxReasonLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'reason must be at most $_maxReasonLength characters.',
      );
    }

    final existing = await _loadForDecision(
      session,
      contributionId: contributionId,
      moderatorId: moderatorId,
      expectedVersion: expectedVersion,
    );

    final evidenceList = await ContributionEvidence.db.find(
      session,
      where: (t) => t.contributionId.equals(contributionId),
      orderBy: (t) => t.id,
    );

    if (credibilityLabel == CredibilityLabel.documented_history &&
        evidenceList.isEmpty) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'Cannot classify as documented_history without at least one attached evidence record.',
      );
    }

    final uploadedMedia = await MediaAsset.db.find(
      session,
      where: (t) =>
          t.contributionId.equals(contributionId) &
          t.uploadStatus.equals(UploadStatus.uploaded),
      orderBy: (t) => t.id,
    );

    final storyContent = await _resolvePublishedContent(session, existing);
    final now = DateTime.now().toUtc();

    // Copy private uploaded media objects into `public` storage before the DB
    // transaction. If the DB transaction fails, newly written public objects
    // are cleaned up and private originals remain intact.
    final promotedMedia = <_PromotedMedia>[];
    try {
      for (final media in uploadedMedia) {
        if (media.storageId == 'public') {
          promotedMedia.add(
            _PromotedMedia(
              asset: media,
              oldPrivatePath: null,
              publicPath: media.storagePath,
            ),
          );
          continue;
        }

        final ext = _extensionFromPath(media.storagePath);
        final publicPath =
            'stories/contrib_$contributionId/${media.id}_${const Uuid().v4()}$ext';
        final byteData = await session.storage.retrieveFile(
          storageId: media.storageId,
          path: media.storagePath,
        );
        await session.storage.storeFile(
          storageId: 'public',
          path: publicPath,
          byteData: byteData,
          options: StoreFileOptions(
            metadata: FileMetadata(contentType: media.mimeType),
          ),
        );
        promotedMedia.add(
          _PromotedMedia(
            asset: media,
            oldPrivatePath: media.storagePath,
            publicPath: publicPath,
          ),
        );
      }

      final result = await session.db.transaction((transaction) async {
        final targetPlaceId = await _resolveOrCreatePlaceId(
          session,
          existing,
          now: now,
          transaction: transaction,
        );

        final publishedStory = await Story.db.insertRow(
          session,
          Story(
            placeId: targetPlaceId,
            title: existing.title,
            content: storyContent,
            category: existing.proposedCategory,
            language: existing.originalLanguage,
            credibilityLabel: credibilityLabel,
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );

        final updatedRows = await Contribution.db.updateWhere(
          session,
          columnValues: (t) => [
            t.status(ContributionStatus.approved),
            t.publishedStoryId(publishedStory.id),
            t.version(existing.version + 1),
            t.updatedAt(now),
          ],
          where: (t) =>
              t.id.equals(contributionId) &
              t.status.equals(ContributionStatus.submitted) &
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

        for (final item in promotedMedia) {
          await MediaAsset.db.updateWhere(
            session,
            columnValues: (t) => [
              t.storyId(publishedStory.id),
              t.storageId('public'),
              t.storagePath(item.publicPath),
              t.updatedAt(now),
            ],
            where: (t) => t.id.equals(item.asset.id!),
            transaction: transaction,
          );
        }

        for (final ev in evidenceList) {
          final existingSource = await StorySource.db.findFirstRow(
            session,
            where: (t) =>
                t.storyId.equals(publishedStory.id!) &
                t.contributionEvidenceId.equals(ev.id!),
            transaction: transaction,
          );
          if (existingSource == null) {
            await StorySource.db.insertRow(
              session,
              StorySource(
                storyId: publishedStory.id!,
                contributionEvidenceId: ev.id,
                sourceType: ev.sourceType,
                title: ev.title,
                url: ev.url,
                authorOrPublisher: ev.authorOrPublisher,
                excerpt: ev.excerpt,
                licenseNote: ev.licenseNote,
                mediaAssetId: ev.mediaAssetId,
                createdAt: now,
              ),
              transaction: transaction,
            );
          }
        }

        final record = await ModerationRecord.db.insertRow(
          session,
          ModerationRecord(
            contributionId: contributionId,
            moderatorUserId: moderatorId,
            action: ModerationAction.approve,
            previousStatus: existing.status,
            newStatus: ContributionStatus.approved,
            assignedCredibilityLabel: credibilityLabel,
            publishedStoryId: publishedStory.id,
            reason: normalizedReason,
            createdAt: now,
          ),
          transaction: transaction,
        );

        return ModerationDecisionResult(
          contribution: updatedRows.first,
          moderationRecord: record,
          publishedStory: publishedStory,
        );
      });

      // Best-effort cleanup of old private copies after transaction commit.
      for (final item in promotedMedia) {
        final oldPath = item.oldPrivatePath;
        if (oldPath == null) continue;
        try {
          if (await session.storage.fileExists(
            storageId: 'private',
            path: oldPath,
          )) {
            await session.storage.deleteFile(
              storageId: 'private',
              path: oldPath,
            );
          }
        } on Exception catch (e) {
          session.log(
            'Non-fatal cleanup failure for private path $oldPath: $e',
            level: LogLevel.warning,
          );
        }
      }

      return result;
    } catch (_) {
      for (final item in promotedMedia) {
        if (item.oldPrivatePath == null) continue;
        try {
          if (await session.storage.fileExists(
            storageId: 'public',
            path: item.publicPath,
          )) {
            await session.storage.deleteFile(
              storageId: 'public',
              path: item.publicPath,
            );
          }
        } on Exception catch (_) {}
      }
      rethrow;
    }
  }

  /// Rejects a `submitted` contribution with a mandatory [reason].
  Future<ModerationDecisionResult> rejectContribution(
    Session session,
    int contributionId, {
    required int expectedVersion,
    required String reason,
  }) async {
    return _transitionWithMandatoryReason(
      session,
      contributionId: contributionId,
      expectedVersion: expectedVersion,
      reason: reason,
      action: ModerationAction.reject,
      targetStatus: ContributionStatus.rejected,
    );
  }

  /// Requests changes on a `submitted` contribution with a mandatory [reason],
  /// allowing the contributor to edit and resubmit.
  Future<ModerationDecisionResult> requestChanges(
    Session session,
    int contributionId, {
    required int expectedVersion,
    required String reason,
  }) async {
    return _transitionWithMandatoryReason(
      session,
      contributionId: contributionId,
      expectedVersion: expectedVersion,
      reason: reason,
      action: ModerationAction.request_changes,
      targetStatus: ContributionStatus.changes_requested,
    );
  }

  /// Returns the immutable moderation audit history for [contributionId].
  ///
  /// Accessible to moderators/admins or the contribution's owner (read-only).
  Future<List<ModerationRecord>> getModerationHistory(
    Session session,
    int contributionId,
  ) async {
    final userId = requireAuthUserId(session);
    final contribution = await _loadContribution(session, contributionId);

    if (contribution.contributorUserId != userId) {
      await _requireModeratorOrAdmin(session, userId);
    }

    return ModerationRecord.db.find(
      session,
      where: (t) => t.contributionId.equals(contributionId),
      orderBy: (t) => t.id,
    );
  }

  Future<ModerationDecisionResult> _transitionWithMandatoryReason(
    Session session, {
    required int contributionId,
    required int expectedVersion,
    required String reason,
    required ModerationAction action,
    required ContributionStatus targetStatus,
  }) async {
    final moderatorId = requireAuthUserId(session);
    await _requireModeratorOrAdmin(session, moderatorId);

    final normalizedReason = _requireReason(reason);
    final existing = await _loadForDecision(
      session,
      contributionId: contributionId,
      moderatorId: moderatorId,
      expectedVersion: expectedVersion,
    );

    final now = DateTime.now().toUtc();
    return session.db.transaction((transaction) async {
      final updatedRows = await Contribution.db.updateWhere(
        session,
        columnValues: (t) => [
          t.status(targetStatus),
          t.version(existing.version + 1),
          t.updatedAt(now),
        ],
        where: (t) =>
            t.id.equals(contributionId) &
            t.status.equals(ContributionStatus.submitted) &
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

      final record = await ModerationRecord.db.insertRow(
        session,
        ModerationRecord(
          contributionId: contributionId,
          moderatorUserId: moderatorId,
          action: action,
          previousStatus: existing.status,
          newStatus: targetStatus,
          assignedCredibilityLabel: null,
          publishedStoryId: null,
          reason: normalizedReason,
          createdAt: now,
        ),
        transaction: transaction,
      );

      return ModerationDecisionResult(
        contribution: updatedRows.first,
        moderationRecord: record,
        publishedStory: null,
      );
    });
  }

  Future<void> _requireModeratorOrAdmin(
    Session session,
    UuidValue userId,
  ) async {
    final isModerator = await userHasRole(session, userId, AppRole.moderator);
    final isAdmin = await userHasRole(session, userId, AppRole.admin);
    if (!isModerator && !isAdmin) {
      throw ApiException(
        code: 'FORBIDDEN',
        message: 'Moderator or administrator role is required.',
      );
    }
  }

  Future<Contribution> _loadContribution(
    Session session,
    int contributionId,
  ) async {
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
    return contribution;
  }

  Future<Contribution> _loadForDecision(
    Session session, {
    required int contributionId,
    required UuidValue moderatorId,
    required int expectedVersion,
  }) async {
    final existing = await _loadContribution(session, contributionId);

    if (existing.contributorUserId == moderatorId) {
      throw ApiException(
        code: 'FORBIDDEN',
        message: 'Contributors cannot moderate their own submissions.',
      );
    }
    if (existing.status != ContributionStatus.submitted) {
      throw ApiException(
        code: 'INVALID_STATE',
        message:
            'Only submitted contributions can be moderated. Current status: "${existing.status.name}".',
      );
    }
    if (existing.version != expectedVersion) {
      throw ApiException(
        code: 'CONFLICT',
        message:
            'Contribution was modified by another request. '
            'Expected version $expectedVersion, found ${existing.version}.',
      );
    }

    return existing;
  }

  Future<String> _resolvePublishedContent(
    Session session,
    Contribution contribution,
  ) async {
    final trimmedOriginal = contribution.originalContent.trim();
    if (trimmedOriginal.isNotEmpty) {
      return trimmedOriginal;
    }

    final transcripts = await ContributionTranscript.db.find(
      session,
      where: (t) =>
          t.contributionId.equals(contribution.id!) &
          t.status.equals(TranscriptStatus.completed),
      orderBy: (t) => t.id,
    );
    for (final t in transcripts) {
      final reviewed = t.reviewedTranscript?.trim();
      if (reviewed != null && reviewed.isNotEmpty) {
        return reviewed;
      }
      final raw = t.rawTranscript?.trim();
      if (raw != null && raw.isNotEmpty) {
        return raw;
      }
    }

    throw ApiException(
      code: 'INVALID_STATE',
      message: 'Contribution has no text or completed transcript to publish.',
    );
  }

  Future<int> _resolveOrCreatePlaceId(
    Session session,
    Contribution contribution, {
    required DateTime now,
    required Transaction transaction,
  }) async {
    if (contribution.placeId != null) {
      return contribution.placeId!;
    }

    final proposedName = contribution.proposedPlaceName?.trim();
    if (proposedName == null ||
        proposedName.isEmpty ||
        contribution.proposedLatitude == null ||
        contribution.proposedLongitude == null) {
      throw ApiException(
        code: 'INVALID_STATE',
        message:
            'Contribution must reference an existing place or include proposed name and coordinates.',
      );
    }

    final createdPlace = await Place.db.insertRow(
      session,
      Place(
        name: proposedName,
        description: 'Community-contributed location.',
        latitude: contribution.proposedLatitude!,
        longitude: contribution.proposedLongitude!,
        address: contribution.proposedAddress?.trim() ?? proposedName,
        category: contribution.proposedCategory.name,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );
    return createdPlace.id!;
  }

  String _requireReason(String reason) {
    final trimmed = reason.trim();
    if (trimmed.isEmpty) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'A non-empty reason is required.',
      );
    }
    if (trimmed.length > _maxReasonLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'reason must be at most $_maxReasonLength characters.',
      );
    }
    return trimmed;
  }

  String? _trimOrNull(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  String _extensionFromPath(String path) {
    final lastDot = path.lastIndexOf('.');
    if (lastDot == -1 || lastDot == path.length - 1) return '';
    return path.substring(lastDot);
  }
}

class _PromotedMedia {
  const _PromotedMedia({
    required this.asset,
    required this.oldPrivatePath,
    required this.publicPath,
  });

  final MediaAsset asset;
  final String? oldPrivatePath;
  final String publicPath;
}
