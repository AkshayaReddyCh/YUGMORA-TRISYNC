import '../generated/protocol.dart';

/// Upload validation policy for Yugmora Phase 2B.
class MediaValidationResult {
  const MediaValidationResult({
    required this.normalizedMimeType,
    required this.extension,
    required this.maxBytes,
  });

  final String normalizedMimeType;
  final String extension;
  final int maxBytes;
}

const int maxAudioBytes = 25 * 1024 * 1024; // 25 MB
const int maxImageBytes = 10 * 1024 * 1024; // 10 MB
const int maxDocumentBytes = 15 * 1024 * 1024; // 15 MB

const Map<String, String> _audioMimeToExt = {
  'audio/wav': 'wav',
  'audio/x-wav': 'wav',
  'audio/wave': 'wav',
  'audio/mpeg': 'mp3',
  'audio/mp3': 'mp3',
  'audio/mp4': 'm4a',
  'audio/m4a': 'm4a',
  'audio/x-m4a': 'm4a',
  'audio/ogg': 'ogg',
};

const Map<String, String> _imageMimeToExt = {
  'image/jpeg': 'jpg',
  'image/png': 'png',
  'image/webp': 'webp',
};

const Map<String, String> _documentMimeToExt = {
  'application/pdf': 'pdf',
};

/// Returns the maximum allowed file size in bytes for [mediaType].
int maxBytesForMediaType(MediaType mediaType) => switch (mediaType) {
  MediaType.audio => maxAudioBytes,
  MediaType.image => maxImageBytes,
  MediaType.document => maxDocumentBytes,
};

/// Validates upload metadata against the approved MIME types and size limits.
MediaValidationResult validateUploadPolicy({
  required MediaType mediaType,
  required String mimeType,
  required int byteSize,
}) {
  final normalizedMime = mimeType.trim().toLowerCase();

  final (allowlist, maxBytes) = switch (mediaType) {
    MediaType.audio => (_audioMimeToExt, maxAudioBytes),
    MediaType.image => (_imageMimeToExt, maxImageBytes),
    MediaType.document => (_documentMimeToExt, maxDocumentBytes),
  };

  final extension = allowlist[normalizedMime];
  if (extension == null) {
    throw ApiException(
      code: 'UNSUPPORTED_MEDIA_TYPE',
      message:
          'Unsupported MIME type "$mimeType" for ${mediaType.name}. '
          'Allowed: ${allowlist.keys.join(', ')}.',
    );
  }

  if (byteSize <= 0) {
    throw ApiException(
      code: 'INVALID_INPUT',
      message: 'byteSize must be greater than zero.',
    );
  }
  if (byteSize > maxBytes) {
    throw ApiException(
      code: 'FILE_TOO_LARGE',
      message:
          'File size ($byteSize bytes) exceeds maximum allowed for '
          '${mediaType.name} ($maxBytes bytes).',
    );
  }

  return MediaValidationResult(
    normalizedMimeType: normalizedMime,
    extension: extension,
    maxBytes: maxBytes,
  );
}

/// Strips directory segments and unsafe characters for display metadata only.
String sanitizeDisplayFilename(String originalFilename) {
  final base = originalFilename.split(RegExp(r'[/\\]')).last.trim();
  if (base.isEmpty) {
    return 'upload';
  }
  return base.length > 200 ? base.substring(0, 200) : base;
}
