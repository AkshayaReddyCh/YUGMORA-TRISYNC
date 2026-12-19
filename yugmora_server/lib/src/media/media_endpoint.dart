import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';
import '../users/role_service.dart';
import 'media_policy.dart';

/// Authenticated endpoint for private direct-upload media management backed by
/// Serverpod Cloud Storage (`private` storage ID).
class MediaEndpoint extends Endpoint {
  static const String _privateStorageId = 'private';
  static const Duration _downloadUrlTtl = Duration(minutes: 15);

  @override
  bool get requireLogin => true;

  /// Validates metadata, creates a `pending_upload` [MediaAsset] record with a
  /// server-generated UUID path, and returns a signed upload description.
  Future<MediaUploadTicket> requestUpload(
    Session session,
    int contributionId, {
    required MediaType mediaType,
    required String originalFilename,
    required String mimeType,
    required int byteSize,
    int? durationSeconds,
    String? caption,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireOwnedEditableContribution(session, contributionId, userId);

    final validated = validateUploadPolicy(
      mediaType: mediaType,
      mimeType: mimeType,
      byteSize: byteSize,
    );

    if (durationSeconds != null && durationSeconds <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'durationSeconds must be positive when provided.',
      );
    }

    final objectId = const Uuid().v4();
    final storagePath =
        'contributions/$contributionId/${userId.uuid}/$objectId.${validated.extension}';
    final displayName = sanitizeDisplayFilename(originalFilename);

    final uploadDescription = await session.storage.createUploadDescription(
      storageId: _privateStorageId,
      path: storagePath,
      options: UploadOptions(
        maxFileSize: validated.maxBytes,
        contentLength: byteSize,
        preventOverwrite: true,
        metadata: FileMetadata(contentType: validated.normalizedMimeType),
      ),
    );

    final now = DateTime.now().toUtc();
    final mediaAsset = await MediaAsset.db.insertRow(
      session,
      MediaAsset(
        ownerUserId: userId,
        contributionId: contributionId,
        storageId: _privateStorageId,
        storagePath: storagePath,
        mediaType: mediaType,
        originalFilename: displayName,
        mimeType: validated.normalizedMimeType,
        byteSize: byteSize,
        durationSeconds: durationSeconds,
        uploadStatus: UploadStatus.pending_upload,
        caption: _trimOrNull(caption),
        createdAt: now,
        updatedAt: now,
      ),
    );

    return MediaUploadTicket(
      mediaAsset: mediaAsset,
      uploadDescription: uploadDescription.toString(),
    );
  }

  /// Verifies the uploaded object in Serverpod Cloud Storage before marking
  /// the [MediaAsset] as `uploaded`.
  Future<MediaAsset> finalizeUpload(
    Session session,
    int mediaAssetId,
  ) async {
    final userId = requireAuthUserId(session);
    final media = await _loadOwnedMedia(session, mediaAssetId, userId);

    if (media.uploadStatus == UploadStatus.uploaded) {
      return media;
    }
    if (media.uploadStatus == UploadStatus.deleted) {
      throw ApiException(
        code: 'INVALID_STATE',
        message: 'Deleted media cannot be finalized.',
      );
    }

    final verified = await session.storage.verifyUpload(
      storageId: media.storageId,
      path: media.storagePath,
    );

    if (!verified) {
      final failed = await MediaAsset.db.updateRow(
        session,
        media.copyWith(
          uploadStatus: UploadStatus.failed,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      throw ApiException(
        code: 'UPLOAD_VERIFICATION_FAILED',
        message:
            'Upload for media asset ${failed.id} could not be verified in storage.',
      );
    }

    final stat = await session.storage.statFile(
      storageId: media.storageId,
      path: media.storagePath,
    );

    final maxBytes = maxBytesForMediaType(media.mediaType);
    if (stat.size > maxBytes) {
      await session.storage.deleteFile(
        storageId: media.storageId,
        path: media.storagePath,
      );
      await MediaAsset.db.updateRow(
        session,
        media.copyWith(
          byteSize: stat.size,
          uploadStatus: UploadStatus.failed,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      throw ApiException(
        code: 'FILE_TOO_LARGE',
        message:
            'Uploaded file size (${stat.size} bytes) exceeds maximum allowed for '
            '${media.mediaType.name} ($maxBytes bytes).',
      );
    }

    return MediaAsset.db.updateRow(
      session,
      media.copyWith(
        byteSize: stat.size,
        uploadStatus: UploadStatus.uploaded,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Deletes an uploaded or pending media asset attached to an owned, editable
  /// contribution.
  Future<bool> removeMedia(Session session, int mediaAssetId) async {
    final userId = requireAuthUserId(session);
    final media = await _loadOwnedMedia(session, mediaAssetId, userId);

    if (media.contributionId != null) {
      await _requireOwnedEditableContribution(
        session,
        media.contributionId!,
        userId,
      );
    }

    if (media.uploadStatus != UploadStatus.deleted) {
      final exists = await session.storage.fileExists(
        storageId: media.storageId,
        path: media.storagePath,
      );
      if (exists) {
        await session.storage.deleteFile(
          storageId: media.storageId,
          path: media.storagePath,
        );
      }

      await MediaAsset.db.updateRow(
        session,
        media.copyWith(
          uploadStatus: UploadStatus.deleted,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    }

    return true;
  }

  /// Returns a download URL for a media asset.
  ///
  /// - Published story media (`storageId == 'public'` and `storyId != null`)
  ///   returns a public download URL for any authenticated reader.
  /// - Private/unapproved media returns a short-lived temporary URL only for
  ///   the owner or a user holding `moderator`/`admin` role.
  Future<String> getDownloadUrl(Session session, int mediaAssetId) async {
    final userId = requireAuthUserId(session);
    if (mediaAssetId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'mediaAssetId must be a positive integer.',
      );
    }

    final media = await MediaAsset.db.findById(session, mediaAssetId);
    if (media == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'MediaAsset with id $mediaAssetId was not found.',
      );
    }

    if (media.uploadStatus != UploadStatus.uploaded) {
      throw ApiException(
        code: 'INVALID_STATE',
        message: 'Media asset is not available for download.',
      );
    }

    if (media.storageId == 'public' && media.storyId != null) {
      final uri = await session.storage.publicDownloadUrl(
        storageId: 'public',
        path: media.storagePath,
      );
      return uri.toString();
    }

    if (media.ownerUserId != userId) {
      final isModerator = await userHasRole(session, userId, AppRole.moderator);
      final isAdmin = await userHasRole(session, userId, AppRole.admin);
      if (!isModerator && !isAdmin) {
        throw ApiException(
          code: 'FORBIDDEN',
          message: 'You do not have permission to access this media asset.',
        );
      }
    }

    final uri = await session.storage.temporaryDownloadUrl(
      storageId: media.storageId,
      path: media.storagePath,
      options: TemporaryDownloadUrlOptions(
        expirationDuration: _downloadUrlTtl,
        downloadFileName: media.originalFilename,
        contentType: media.mimeType,
      ),
    );
    return uri.toString();
  }

  Future<MediaAsset> _loadOwnedMedia(
    Session session,
    int mediaAssetId,
    UuidValue userId,
  ) async {
    if (mediaAssetId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'mediaAssetId must be a positive integer.',
      );
    }
    final media = await MediaAsset.db.findById(session, mediaAssetId);
    if (media == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'MediaAsset with id $mediaAssetId was not found.',
      );
    }
    if (media.ownerUserId != userId) {
      throw ApiException(
        code: 'FORBIDDEN',
        message: 'You do not have permission to modify this media asset.',
      );
    }
    return media;
  }

  Future<Contribution> _requireOwnedEditableContribution(
    Session session,
    int contributionId,
    UuidValue userId,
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

  String? _trimOrNull(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
