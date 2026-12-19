import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'contribution_constants.dart';

/// Authenticated endpoint for attaching and removing supporting evidence
/// records on editable contributions.
class ContributionEvidenceEndpoint extends Endpoint {
  static const int _maxTitleLength = 250;
  static const int _maxExcerptLength = 2000;

  @override
  bool get requireLogin => true;

  /// Adds a supporting evidence record to an owned, editable contribution.
  Future<ContributionEvidence> addEvidence(
    Session session,
    int contributionId, {
    required EvidenceSourceType sourceType,
    required String title,
    String? url,
    String? authorOrPublisher,
    String? excerpt,
    String? licenseNote,
    int? mediaAssetId,
  }) async {
    final userId = requireAuthUserId(session);
    await _requireOwnedEditableContribution(session, contributionId, userId);

    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty || trimmedTitle.length > _maxTitleLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'title must be between 1 and $_maxTitleLength characters.',
      );
    }

    final normalizedUrl = _validateOptionalUrl(url);
    final trimmedExcerpt = _trimOrNull(excerpt);
    if (trimmedExcerpt != null && trimmedExcerpt.length > _maxExcerptLength) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'excerpt must be at most $_maxExcerptLength characters.',
      );
    }

    if (mediaAssetId != null) {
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
      if (media.ownerUserId != userId ||
          media.contributionId != contributionId ||
          media.uploadStatus != UploadStatus.uploaded) {
        throw ApiException(
          code: 'INVALID_INPUT',
          message:
              'Evidence media must be an uploaded asset owned by you and attached to this contribution.',
        );
      }
    }

    return ContributionEvidence.db.insertRow(
      session,
      ContributionEvidence(
        contributionId: contributionId,
        sourceType: sourceType,
        title: trimmedTitle,
        url: normalizedUrl,
        authorOrPublisher: _trimOrNull(authorOrPublisher),
        excerpt: trimmedExcerpt,
        licenseNote: _trimOrNull(licenseNote),
        mediaAssetId: mediaAssetId,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Removes an evidence record from an owned, editable contribution.
  Future<bool> removeEvidence(Session session, int evidenceId) async {
    final userId = requireAuthUserId(session);
    if (evidenceId <= 0) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'evidenceId must be a positive integer.',
      );
    }

    final evidence = await ContributionEvidence.db.findById(
      session,
      evidenceId,
    );
    if (evidence == null) {
      throw ApiException(
        code: 'NOT_FOUND',
        message: 'Evidence with id $evidenceId was not found.',
      );
    }

    await _requireOwnedEditableContribution(
      session,
      evidence.contributionId,
      userId,
    );

    final deleted = await ContributionEvidence.db.deleteRow(session, evidence);
    return deleted.id != null;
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

  String? _validateOptionalUrl(String? url) {
    final trimmed = _trimOrNull(url);
    if (trimmed == null) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null ||
        !uri.hasAuthority ||
        (uri.scheme != 'http' && uri.scheme != 'https')) {
      throw ApiException(
        code: 'INVALID_INPUT',
        message: 'url must be a valid http or https URL.',
      );
    }
    return trimmed;
  }

  String? _trimOrNull(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
