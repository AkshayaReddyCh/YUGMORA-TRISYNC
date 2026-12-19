import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../contributions/contribution_constants.dart';
import '../generated/protocol.dart';
import 'speech_to_text_provider.dart';

/// Authenticated endpoint for audio transcription via Gnani AI Prisma and
/// separate contributor transcript review.
///
/// Raw STT output is stored in `ContributionTranscript.rawTranscript` and is
/// never overwritten by contributor edits (`reviewedTranscript`) or by
/// `Contribution.originalContent`.
class SpeechEndpoint extends Endpoint {
  static const int _maxReviewedTranscriptLength = 20000;

  /// Optional test hook for injecting a fake [SpeechToTextProvider] in
  /// integration tests without making live external API calls.
  static SpeechToTextProvider? providerOverride;

  static const SpeechToTextProvider _defaultProvider = GnaniPrismaSttProvider();

  @override
  bool get requireLogin => true;

  /// Transcribes an uploaded audio asset belonging to an owned, editable
  /// contribution. Records a separate [ContributionTranscript] row.
  Future<ContributionTranscript> transcribeContributionAudio(
    Session session,
    int contributionId,
    int audioMediaAssetId, {
    String? languageCode,
  }) async {
    final userId = requireAuthUserId(session);
    final contribution = await _requireOwnedEditableContribution(
      session,
      contributionId,
      userId,
    );

    if (audioMediaAssetId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'audioMediaAssetId must be a positive integer.',
      );
    }

    final media = await MediaAsset.db.findById(session, audioMediaAssetId);
    if (media == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'MediaAsset with id $audioMediaAssetId was not found.',
      );
    }
    if (media.ownerUserId != userId || media.contributionId != contributionId) {
      throw ApiException(
        code: 'FORBIDDEN',
        message:
            'You do not have permission to transcribe this audio media asset.',
      );
    }
    if (media.mediaType != MediaType.audio) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'Only audio media assets can be transcribed.',
      );
    }
    if (media.uploadStatus != UploadStatus.uploaded) {
      throw ApiException(
        code: 'INVALID_STATE',
        message: 'Audio upload must be finalized before transcription.',
      );
    }

    final effectiveLanguage = normalizeAndValidateLanguage(
      languageCode ?? contribution.originalLanguage,
    );
    final provider = providerOverride ?? _defaultProvider;
    final now = DateTime.now().toUtc();

    final record = await ContributionTranscript.db.insertRow(
      session,
      ContributionTranscript(
        contributionId: contributionId,
        audioMediaAssetId: audioMediaAssetId,
        languageCode: effectiveLanguage,
        provider: provider.providerName,
        status: TranscriptStatus.processing,
        rawTranscript: null,
        reviewedTranscript: null,
        detectedLanguageCode: null,
        providerRequestId: null,
        errorMessage: null,
        createdAt: now,
        updatedAt: now,
        reviewedAt: null,
      ),
    );

    try {
      final byteData = await session.storage.retrieveFile(
        storageId: media.storageId,
        path: media.storagePath,
      );
      final bytes = Uint8List.sublistView(
        byteData.buffer.asUint8List(),
        byteData.offsetInBytes,
        byteData.offsetInBytes + byteData.lengthInBytes,
      );

      final result = await provider.transcribe(
        session: session,
        audioBytes: bytes,
        filename: media.originalFilename,
        mimeType: media.mimeType,
        languageCode: effectiveLanguage,
      );

      return await ContributionTranscript.db.updateRow(
        session,
        record.copyWith(
          status: TranscriptStatus.completed,
          rawTranscript: result.transcript,
          detectedLanguageCode: result.detectedLanguageCode,
          providerRequestId: result.requestId,
          errorMessage: null,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    } on ApiException catch (e) {
      await ContributionTranscript.db.updateRow(
        session,
        record.copyWith(
          status: TranscriptStatus.failed,
          errorMessage: e.message,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      rethrow;
    } on Exception {
      await ContributionTranscript.db.updateRow(
        session,
        record.copyWith(
          status: TranscriptStatus.failed,
          errorMessage: 'Transcription failed unexpectedly.',
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      throw ApiException(
        code: 'EXTERNAL_SERVICE_ERROR',
        message: 'Transcription failed unexpectedly.',
      );
    }
  }

  /// Saves the contributor's corrected transcript separately from
  /// `rawTranscript` and `Contribution.originalContent`.
  Future<ContributionTranscript> saveTranscriptReview(
    Session session,
    int transcriptId,
    String reviewedTranscript,
  ) async {
    final userId = requireAuthUserId(session);
    if (transcriptId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'transcriptId must be a positive integer.',
      );
    }

    final record = await ContributionTranscript.db.findById(
      session,
      transcriptId,
    );
    if (record == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Transcript with id $transcriptId was not found.',
      );
    }

    await _requireOwnedEditableContribution(
      session,
      record.contributionId,
      userId,
    );

    if (record.status != TranscriptStatus.completed) {
      throw ApiException(
        code: 'INVALID_STATE',
        message: 'Only completed transcripts can be reviewed.',
      );
    }

    final trimmed = reviewedTranscript.trim();
    if (trimmed.isEmpty) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'reviewedTranscript must not be empty.',
      );
    }
    if (trimmed.length > _maxReviewedTranscriptLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message:
            'reviewedTranscript must be at most $_maxReviewedTranscriptLength characters.',
      );
    }

    final now = DateTime.now().toUtc();
    return ContributionTranscript.db.updateRow(
      session,
      record.copyWith(
        reviewedTranscript: trimmed,
        reviewedAt: now,
        updatedAt: now,
      ),
    );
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
}
