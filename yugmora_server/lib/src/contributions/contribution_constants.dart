import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// The five supported Yugmora languages (ISO 639-1 codes).
const Set<String> supportedContributionLanguages = {
  'en', // English
  'te', // Telugu
  'hi', // Hindi
  'mr', // Marathi
  'kn', // Kannada
};

/// Maps Yugmora ISO 639-1 language codes to Gnani Prisma BCP-47 codes.
const Map<String, String> gnaniLanguageCodes = {
  'en': 'en-IN',
  'te': 'te-IN',
  'hi': 'hi-IN',
  'mr': 'mr-IN',
  'kn': 'kn-IN',
};

/// Returns `true` if a contribution may still be edited by its owner.
bool isContributionEditable(ContributionStatus status) {
  return status == ContributionStatus.draft ||
      status == ContributionStatus.changes_requested;
}

/// Derives the authenticated user's UUID strictly from the Serverpod session.
UuidValue requireAuthUserId(Session session) {
  final authInfo = session.authenticated;
  if (authInfo == null) {
    throw ApiException(
      code: 'UNAUTHENTICATED',
      message: 'Authentication is required.',
    );
  }
  return authInfo.authUserId;
}

/// Validates and normalizes a required language code.
String normalizeAndValidateLanguage(String languageCode) {
  final normalized = languageCode.trim().toLowerCase();
  if (!supportedContributionLanguages.contains(normalized)) {
    throw ApiException(
      code: 'INVALID_INPUT',
      message:
          'Unsupported language "$languageCode". '
          'Supported codes: ${supportedContributionLanguages.join(', ')}.',
    );
  }
  return normalized;
}
