/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yugmora_client/src/protocol/app_role.dart' as _i1dqz94b;
import 'package:yugmora_client/src/protocol/contribution.dart' as _iy206fzu;
import 'package:yugmora_client/src/protocol/contribution_detail.dart'
    as _i7nhk10l;
import 'package:yugmora_client/src/protocol/contribution_evidence.dart'
    as _isbbralg;
import 'package:yugmora_client/src/protocol/contribution_page.dart'
    as _ie20oh2c;
import 'package:yugmora_client/src/protocol/contribution_status.dart'
    as _ialjgjmj;
import 'package:yugmora_client/src/protocol/contribution_transcript.dart'
    as _iluooqoh;
import 'package:yugmora_client/src/protocol/credibility_label.dart'
    as _istnpgud;
import 'package:yugmora_client/src/protocol/evidence_source_type.dart'
    as _igfw42cv;
import 'package:yugmora_client/src/protocol/external_google_place.dart'
    as _io1bpor2;
import 'package:yugmora_client/src/protocol/greetings/greeting.dart'
    as _isqusrkk;
import 'package:yugmora_client/src/protocol/media_asset.dart' as _ien99dhv;
import 'package:yugmora_client/src/protocol/media_type.dart' as _ixuc7b7w;
import 'package:yugmora_client/src/protocol/media_upload_ticket.dart'
    as _isu2cnck;
import 'package:yugmora_client/src/protocol/moderation_decision_result.dart'
    as _i9orklio;
import 'package:yugmora_client/src/protocol/moderation_record.dart'
    as _ijqkn9dq;
import 'package:yugmora_client/src/protocol/place.dart' as _i2ayk276;
import 'package:yugmora_client/src/protocol/place_explanation_response.dart'
    as _ih1m50ev;
import 'package:yugmora_client/src/protocol/place_page.dart' as _iqrt3elo;
import 'package:yugmora_client/src/protocol/saved_story.dart' as _iu34g4h5;
import 'package:yugmora_client/src/protocol/saved_story_page.dart' as _ih5zgtd7;
import 'package:yugmora_client/src/protocol/story.dart' as _isebvsze;
import 'package:yugmora_client/src/protocol/story_category.dart' as _i82gfm1l;
import 'package:yugmora_client/src/protocol/story_detail.dart' as _izlgtu84;
import 'package:yugmora_client/src/protocol/story_narration_response.dart'
    as _i7lobmc5;
import 'package:yugmora_client/src/protocol/story_page.dart' as _iai85r44;
import 'package:yugmora_client/src/protocol/story_summary_response.dart'
    as _i2s8no9b;
import 'package:yugmora_client/src/protocol/story_translation_response.dart'
    as _iwg41wqn;
import 'package:yugmora_client/src/protocol/stt_output_mode.dart' as _iydmw8s5;
import 'package:yugmora_client/src/protocol/user_profile_response.dart'
    as _iivb31wm;
import 'package:yugmora_client/src/protocol/wikimedia_article_summary.dart'
    as _ibuhn0ay;
import 'package:yugmora_client/src/protocol/wikimedia_search_hit.dart'
    as _inm1dnoo;
import 'protocol.dart' as _il2as5qe;

/// Authenticated endpoint providing AI-assisted story summarization,
/// translation, and source-grounded place explanations via Gnani Evon LLM.
///
/// Strictly enforces:
/// - Only approved, published stories are accessible.
/// - Original story text, credibility labels, and provenance sources remain
///   unchanged.
/// - No autonomous tool calling or backend state mutations from model output.
/// {@category Endpoint}
class EndpointAi extends _isc.EndpointRef {
  EndpointAi(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ai';

  /// Generates an AI-assisted summary of an approved, published [Story],
  /// preserving its epistemic label, meaning, and provenance sources.
  _ida.Future<_i2s8no9b.StorySummaryResponse> summarizeStory(
    int storyId, {
    String? languageCode,
  }) => caller.callServerEndpoint<_i2s8no9b.StorySummaryResponse>(
    'ai',
    'summarizeStory',
    {
      'storyId': storyId,
      'languageCode': languageCode,
    },
  );

  /// Translates an approved, published [Story] into [targetLanguage] without
  /// modifying the original stored [Story] record.
  _ida.Future<_iwg41wqn.StoryTranslationResponse> translateStory(
    int storyId, {
    required String targetLanguage,
  }) => caller.callServerEndpoint<_iwg41wqn.StoryTranslationResponse>(
    'ai',
    'translateStory',
    {
      'storyId': storyId,
      'targetLanguage': targetLanguage,
    },
  );

  /// Explains a Jagathi [Place] using only approved Jagathi stories and
  /// optional Wikimedia reference context.
  _ida.Future<_ih1m50ev.PlaceExplanationResponse> explainPlace(
    int placeId, {
    String? languageCode,
    String? wikimediaTitle,
    String? wikimediaLanguageCode,
  }) => caller.callServerEndpoint<_ih1m50ev.PlaceExplanationResponse>(
    'ai',
    'explainPlace',
    {
      'placeId': placeId,
      'languageCode': languageCode,
      'wikimediaTitle': wikimediaTitle,
      'wikimediaLanguageCode': wikimediaLanguageCode,
    },
  );
}

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Authenticated endpoint for creating, editing, submitting, and viewing
/// community contributions.
///
/// Any authenticated user may create and manage their own contributions.
/// {@category Endpoint}
class EndpointContribution extends _isc.EndpointRef {
  EndpointContribution(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'contribution';

  /// Creates a new draft contribution owned by the authenticated caller.
  _ida.Future<_iy206fzu.Contribution> createDraft({
    int? placeId,
    String? proposedPlaceName,
    double? proposedLatitude,
    double? proposedLongitude,
    String? proposedAddress,
    required String title,
    required String originalContent,
    required String originalLanguage,
    required _i82gfm1l.StoryCategory proposedCategory,
  }) => caller.callServerEndpoint<_iy206fzu.Contribution>(
    'contribution',
    'createDraft',
    {
      'placeId': placeId,
      'proposedPlaceName': proposedPlaceName,
      'proposedLatitude': proposedLatitude,
      'proposedLongitude': proposedLongitude,
      'proposedAddress': proposedAddress,
      'title': title,
      'originalContent': originalContent,
      'originalLanguage': originalLanguage,
      'proposedCategory': proposedCategory,
    },
  );

  /// Partially updates an editable draft using optimistic concurrency control.
  ///
  /// Throws `ApiException(code: 'CONFLICT')` when [expectedVersion] does not
  /// match the stored version.
  _ida.Future<_iy206fzu.Contribution> updateDraft(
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
    _i82gfm1l.StoryCategory? proposedCategory,
  }) => caller.callServerEndpoint<_iy206fzu.Contribution>(
    'contribution',
    'updateDraft',
    {
      'contributionId': contributionId,
      'expectedVersion': expectedVersion,
      'placeId': placeId,
      'proposedPlaceName': proposedPlaceName,
      'proposedLatitude': proposedLatitude,
      'proposedLongitude': proposedLongitude,
      'proposedAddress': proposedAddress,
      'title': title,
      'originalContent': originalContent,
      'originalLanguage': originalLanguage,
      'proposedCategory': proposedCategory,
    },
  );

  /// Submits an editable draft for review using optimistic concurrency.
  ///
  /// Requires either non-empty `originalContent` or at least one completed
  /// transcript linked to this contribution.
  _ida.Future<_iy206fzu.Contribution> submitContribution(
    int contributionId, {
    required int expectedVersion,
  }) => caller.callServerEndpoint<_iy206fzu.Contribution>(
    'contribution',
    'submitContribution',
    {
      'contributionId': contributionId,
      'expectedVersion': expectedVersion,
    },
  );

  /// Lists the authenticated user's own contributions with pagination.
  _ida.Future<_ie20oh2c.ContributionPage> getMyContributions({
    required int limit,
    required int offset,
    _ialjgjmj.ContributionStatus? status,
  }) => caller.callServerEndpoint<_ie20oh2c.ContributionPage>(
    'contribution',
    'getMyContributions',
    {
      'limit': limit,
      'offset': offset,
      'status': status,
    },
  );

  /// Returns a contribution with its evidence, media, and transcripts.
  ///
  /// Accessible only to the contributor or a user with `moderator`/`admin` role.
  _ida.Future<_i7nhk10l.ContributionDetail> getContributionDetail(
    int contributionId,
  ) => caller.callServerEndpoint<_i7nhk10l.ContributionDetail>(
    'contribution',
    'getContributionDetail',
    {'contributionId': contributionId},
  );
}

/// Authenticated endpoint for attaching and removing supporting evidence
/// records on editable contributions.
/// {@category Endpoint}
class EndpointContributionEvidence extends _isc.EndpointRef {
  EndpointContributionEvidence(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'contributionEvidence';

  /// Adds a supporting evidence record to an owned, editable contribution.
  _ida.Future<_isbbralg.ContributionEvidence> addEvidence(
    int contributionId, {
    required _igfw42cv.EvidenceSourceType sourceType,
    required String title,
    String? url,
    String? authorOrPublisher,
    String? excerpt,
    String? licenseNote,
    int? mediaAssetId,
  }) => caller.callServerEndpoint<_isbbralg.ContributionEvidence>(
    'contributionEvidence',
    'addEvidence',
    {
      'contributionId': contributionId,
      'sourceType': sourceType,
      'title': title,
      'url': url,
      'authorOrPublisher': authorOrPublisher,
      'excerpt': excerpt,
      'licenseNote': licenseNote,
      'mediaAssetId': mediaAssetId,
    },
  );

  /// Removes an evidence record from an owned, editable contribution.
  _ida.Future<bool> removeEvidence(int evidenceId) =>
      caller.callServerEndpoint<bool>(
        'contributionEvidence',
        'removeEvidence',
        {'evidenceId': evidenceId},
      );
}

/// Authenticated endpoint for external Google Places API (New) and Wikimedia
/// reference discovery, plus explicit Jagathi Place association.
/// {@category Endpoint}
class EndpointDiscovery extends _isc.EndpointRef {
  EndpointDiscovery(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'discovery';

  /// Searches nearby external places via Google Places API (New).
  /// Never creates permanent Jagathi [Place] rows.
  _ida.Future<List<_io1bpor2.ExternalGooglePlace>> searchNearbyGooglePlaces(
    double latitude,
    double longitude, {
    required double radiusMeters,
    List<String>? includedTypes,
    required int maxResultCount,
  }) => caller.callServerEndpoint<List<_io1bpor2.ExternalGooglePlace>>(
    'discovery',
    'searchNearbyGooglePlaces',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
      'includedTypes': includedTypes,
      'maxResultCount': maxResultCount,
    },
  );

  /// Searches external places by text query via Google Places API (New).
  /// Never creates permanent Jagathi [Place] rows.
  _ida.Future<List<_io1bpor2.ExternalGooglePlace>> searchGooglePlacesByText(
    String query, {
    double? latitude,
    double? longitude,
    double? radiusMeters,
    required int maxResultCount,
  }) => caller.callServerEndpoint<List<_io1bpor2.ExternalGooglePlace>>(
    'discovery',
    'searchGooglePlacesByText',
    {
      'query': query,
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
      'maxResultCount': maxResultCount,
    },
  );

  /// Retrieves details for a Google Place ID via Google Places API (New).
  _ida.Future<_io1bpor2.ExternalGooglePlace> getGooglePlaceDetails(
    String googlePlaceId,
  ) => caller.callServerEndpoint<_io1bpor2.ExternalGooglePlace>(
    'discovery',
    'getGooglePlaceDetails',
    {'googlePlaceId': googlePlaceId},
  );

  /// Searches Wikimedia articles in one of the five supported languages.
  _ida.Future<List<_inm1dnoo.WikimediaSearchHit>> searchWikimediaArticles(
    String query, {
    required String languageCode,
    required int limit,
  }) => caller.callServerEndpoint<List<_inm1dnoo.WikimediaSearchHit>>(
    'discovery',
    'searchWikimediaArticles',
    {
      'query': query,
      'languageCode': languageCode,
      'limit': limit,
    },
  );

  /// Retrieves a Wikimedia article summary with source URL and license
  /// attribution metadata. External reference only.
  _ida.Future<_ibuhn0ay.WikimediaArticleSummary> getWikimediaArticleSummary(
    String title, {
    required String languageCode,
  }) => caller.callServerEndpoint<_ibuhn0ay.WikimediaArticleSummary>(
    'discovery',
    'getWikimediaArticleSummary',
    {
      'title': title,
      'languageCode': languageCode,
    },
  );

  /// Explicitly associates an existing Jagathi [Place] with a stable Google
  /// Place ID. Restricted to `moderator` and `admin` roles.
  _ida.Future<_i2ayk276.Place> associateGooglePlaceWithJagathi(
    int placeId,
    String googlePlaceId,
  ) => caller.callServerEndpoint<_i2ayk276.Place>(
    'discovery',
    'associateGooglePlaceWithJagathi',
    {
      'placeId': placeId,
      'googlePlaceId': googlePlaceId,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_isqusrkk.Greeting> hello(String name) =>
      caller.callServerEndpoint<_isqusrkk.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Authenticated endpoint for private direct-upload media management backed by
/// Serverpod Cloud Storage (`private` storage ID).
/// {@category Endpoint}
class EndpointMedia extends _isc.EndpointRef {
  EndpointMedia(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'media';

  /// Validates metadata, creates a `pending_upload` [MediaAsset] record with a
  /// server-generated UUID path, and returns a signed upload description.
  _ida.Future<_isu2cnck.MediaUploadTicket> requestUpload(
    int contributionId, {
    required _ixuc7b7w.MediaType mediaType,
    required String originalFilename,
    required String mimeType,
    required int byteSize,
    int? durationSeconds,
    String? caption,
  }) => caller.callServerEndpoint<_isu2cnck.MediaUploadTicket>(
    'media',
    'requestUpload',
    {
      'contributionId': contributionId,
      'mediaType': mediaType,
      'originalFilename': originalFilename,
      'mimeType': mimeType,
      'byteSize': byteSize,
      'durationSeconds': durationSeconds,
      'caption': caption,
    },
  );

  /// Verifies the uploaded object in Serverpod Cloud Storage before marking
  /// the [MediaAsset] as `uploaded`.
  _ida.Future<_ien99dhv.MediaAsset> finalizeUpload(int mediaAssetId) =>
      caller.callServerEndpoint<_ien99dhv.MediaAsset>(
        'media',
        'finalizeUpload',
        {'mediaAssetId': mediaAssetId},
      );

  /// Deletes an uploaded or pending media asset attached to an owned, editable
  /// contribution.
  _ida.Future<bool> removeMedia(int mediaAssetId) =>
      caller.callServerEndpoint<bool>(
        'media',
        'removeMedia',
        {'mediaAssetId': mediaAssetId},
      );

  /// Returns a download URL for a media asset.
  ///
  /// - Published story media (`storageId == 'public'` and `storyId != null`)
  ///   returns a public download URL for any authenticated reader.
  /// - Private/unapproved media returns a short-lived temporary URL only for
  ///   the owner or a user holding `moderator`/`admin` role.
  _ida.Future<String> getDownloadUrl(int mediaAssetId) =>
      caller.callServerEndpoint<String>(
        'media',
        'getDownloadUrl',
        {'mediaAssetId': mediaAssetId},
      );
}

/// Authenticated endpoint for moderating and verifying community contributions.
///
/// All queue, review, and decision operations require `AppRole.moderator` or
/// `AppRole.admin` verified directly against PostgreSQL `user_roles`.
/// Contributors are blocked from moderating their own submissions.
/// {@category Endpoint}
class EndpointModeration extends _isc.EndpointRef {
  EndpointModeration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'moderation';

  /// Lists contributions awaiting moderation (`status == submitted`), ordered
  /// oldest-first for FIFO review.
  _ida.Future<_ie20oh2c.ContributionPage> listPendingContributions({
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<_ie20oh2c.ContributionPage>(
    'moderation',
    'listPendingContributions',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  /// Retrieves a contribution along with its evidence, media, and transcripts
  /// for moderator review.
  _ida.Future<_i7nhk10l.ContributionDetail> getContributionForReview(
    int contributionId,
  ) => caller.callServerEndpoint<_i7nhk10l.ContributionDetail>(
    'moderation',
    'getContributionForReview',
    {'contributionId': contributionId},
  );

  /// Approves a `submitted` contribution, assigns an explicit
  /// [credibilityLabel], publishes a [Story] (preserving the original
  /// contribution untouched), and records an immutable [ModerationRecord].
  ///
  /// Assigning [CredibilityLabel.documented_history] requires at least one
  /// attached [ContributionEvidence] record.
  _ida.Future<_i9orklio.ModerationDecisionResult> approveContribution(
    int contributionId, {
    required int expectedVersion,
    required _istnpgud.CredibilityLabel credibilityLabel,
    String? reason,
  }) => caller.callServerEndpoint<_i9orklio.ModerationDecisionResult>(
    'moderation',
    'approveContribution',
    {
      'contributionId': contributionId,
      'expectedVersion': expectedVersion,
      'credibilityLabel': credibilityLabel,
      'reason': reason,
    },
  );

  /// Rejects a `submitted` contribution with a mandatory [reason].
  _ida.Future<_i9orklio.ModerationDecisionResult> rejectContribution(
    int contributionId, {
    required int expectedVersion,
    required String reason,
  }) => caller.callServerEndpoint<_i9orklio.ModerationDecisionResult>(
    'moderation',
    'rejectContribution',
    {
      'contributionId': contributionId,
      'expectedVersion': expectedVersion,
      'reason': reason,
    },
  );

  /// Requests changes on a `submitted` contribution with a mandatory [reason],
  /// allowing the contributor to edit and resubmit.
  _ida.Future<_i9orklio.ModerationDecisionResult> requestChanges(
    int contributionId, {
    required int expectedVersion,
    required String reason,
  }) => caller.callServerEndpoint<_i9orklio.ModerationDecisionResult>(
    'moderation',
    'requestChanges',
    {
      'contributionId': contributionId,
      'expectedVersion': expectedVersion,
      'reason': reason,
    },
  );

  /// Returns the immutable moderation audit history for [contributionId].
  ///
  /// Accessible to moderators/admins or the contribution's owner (read-only).
  _ida.Future<List<_ijqkn9dq.ModerationRecord>> getModerationHistory(
    int contributionId,
  ) => caller.callServerEndpoint<List<_ijqkn9dq.ModerationRecord>>(
    'moderation',
    'getModerationHistory',
    {'contributionId': contributionId},
  );
}

/// Endpoints for discovering and inspecting places in Yugmora.
/// {@category Endpoint}
class EndpointPlace extends _isc.EndpointRef {
  EndpointPlace(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'place';

  /// Discovers places with pagination, optional text search, and optional
  /// geographic radius filtering.
  ///
  /// When any of [latitude], [longitude], or [radiusKm] is supplied, all three
  /// must be provided together.
  _ida.Future<_iqrt3elo.PlacePage> discoverPlaces({
    required int limit,
    required int offset,
    String? search,
    double? latitude,
    double? longitude,
    double? radiusKm,
  }) => caller.callServerEndpoint<_iqrt3elo.PlacePage>(
    'place',
    'discoverPlaces',
    {
      'limit': limit,
      'offset': offset,
      'search': search,
      'latitude': latitude,
      'longitude': longitude,
      'radiusKm': radiusKm,
    },
  );

  /// Retrieves a single place by its [placeId].
  ///
  /// Throws [ApiException] with `INVALID_INPUT` for non-positive IDs and
  /// `NOT_FOUND` when no matching place exists.
  _ida.Future<_i2ayk276.Place> getPlaceDetails(int placeId) =>
      caller.callServerEndpoint<_i2ayk276.Place>(
        'place',
        'getPlaceDetails',
        {'placeId': placeId},
      );
}

/// Authenticated endpoint for Gnani AI Prisma speech-to-text, separate
/// contributor transcript review, and Timbre TTS narration for approved stories.
/// {@category Endpoint}
class EndpointSpeech extends _isc.EndpointRef {
  EndpointSpeech(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'speech';

  /// Transcribes an uploaded audio asset belonging to an owned, editable
  /// contribution. Records a separate [ContributionTranscript] row.
  _ida.Future<_iluooqoh.ContributionTranscript> transcribeContributionAudio(
    int contributionId,
    int audioMediaAssetId, {
    String? languageCode,
    _iydmw8s5.SttOutputMode? outputMode,
    bool? autoDetectLanguage,
    List<String>? keyTerms,
  }) => caller.callServerEndpoint<_iluooqoh.ContributionTranscript>(
    'speech',
    'transcribeContributionAudio',
    {
      'contributionId': contributionId,
      'audioMediaAssetId': audioMediaAssetId,
      'languageCode': languageCode,
      'outputMode': outputMode,
      'autoDetectLanguage': autoDetectLanguage,
      'keyTerms': keyTerms,
    },
  );

  /// Saves the contributor's corrected transcript separately from
  /// `rawTranscript` and `Contribution.originalContent`.
  _ida.Future<_iluooqoh.ContributionTranscript> saveTranscriptReview(
    int transcriptId,
    String reviewedTranscript,
  ) => caller.callServerEndpoint<_iluooqoh.ContributionTranscript>(
    'speech',
    'saveTranscriptReview',
    {
      'transcriptId': transcriptId,
      'reviewedTranscript': reviewedTranscript,
    },
  );

  /// Generates audio narration via Gnani Timbre TTS for an approved,
  /// published [Story] without altering the story's meaning or persisting
  /// temporary audio publicly.
  _ida.Future<_i7lobmc5.StoryNarrationResponse> narrateApprovedStory(
    int storyId, {
    String? languageCode,
    String? voice,
  }) => caller.callServerEndpoint<_i7lobmc5.StoryNarrationResponse>(
    'speech',
    'narrateApprovedStory',
    {
      'storyId': storyId,
      'languageCode': languageCode,
      'voice': voice,
    },
  );
}

/// Authenticated endpoint for bookmarking and listing a user's saved stories.
/// {@category Endpoint}
class EndpointSavedStory extends _isc.EndpointRef {
  EndpointSavedStory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'savedStory';

  /// Saves [storyId] for the authenticated user.
  ///
  /// Repeated calls for the same story are idempotent and do not create
  /// duplicate bookmarks.
  _ida.Future<_iu34g4h5.SavedStory> saveStory(int storyId) =>
      caller.callServerEndpoint<_iu34g4h5.SavedStory>(
        'savedStory',
        'saveStory',
        {'storyId': storyId},
      );

  /// Removes [storyId] from the authenticated user's saved stories.
  ///
  /// Returns `true` if a bookmark was removed, or `false` if none existed.
  _ida.Future<bool> unsaveStory(int storyId) => caller.callServerEndpoint<bool>(
    'savedStory',
    'unsaveStory',
    {'storyId': storyId},
  );

  /// Lists the authenticated user's saved stories ordered newest-first.
  _ida.Future<_ih5zgtd7.SavedStoryPage> listSavedStories({
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<_ih5zgtd7.SavedStoryPage>(
    'savedStory',
    'listSavedStories',
    {
      'limit': limit,
      'offset': offset,
    },
  );
}

/// Endpoints for retrieving stories associated with places in Yugmora.
/// {@category Endpoint}
class EndpointStory extends _isc.EndpointRef {
  EndpointStory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'story';

  /// Retrieves stories for a given [placeId] with pagination and optional
  /// [category] filtering.
  _ida.Future<_iai85r44.StoryPage> getStoriesForPlace(
    int placeId, {
    required int limit,
    required int offset,
    _i82gfm1l.StoryCategory? category,
  }) => caller.callServerEndpoint<_iai85r44.StoryPage>(
    'story',
    'getStoriesForPlace',
    {
      'placeId': placeId,
      'limit': limit,
      'offset': offset,
      'category': category,
    },
  );

  /// Retrieves a single story by its [storyId].
  ///
  /// Throws [ApiException] with `INVALID_INPUT` for non-positive IDs and
  /// `NOT_FOUND` when no matching story exists.
  _ida.Future<_isebvsze.Story> getStoryDetails(int storyId) =>
      caller.callServerEndpoint<_isebvsze.Story>(
        'story',
        'getStoryDetails',
        {'storyId': storyId},
      );

  /// Retrieves a published story together with its provenance [StorySource]
  /// records, approved public [MediaAsset]s, and caller bookmark status.
  _ida.Future<_izlgtu84.StoryDetail> getStoryDetailWithProvenance(
    int storyId,
  ) => caller.callServerEndpoint<_izlgtu84.StoryDetail>(
    'story',
    'getStoryDetailWithProvenance',
    {'storyId': storyId},
  );

  /// Returns a public download URL for an approved, published story media
  /// asset. Rejects private or unapproved media.
  _ida.Future<String> getPublicStoryMediaUrl(int mediaAssetId) =>
      caller.callServerEndpoint<String>(
        'story',
        'getPublicStoryMediaUrl',
        {'mediaAssetId': mediaAssetId},
      );
}

/// Authenticated endpoint for managing the caller's own Yugmora app profile
/// and inspecting assigned application roles.
///
/// Role assignment is intentionally NOT exposed here; roles are granted or
/// revoked strictly via authorized server-side administrative processes.
/// {@category Endpoint}
class EndpointUserProfile extends _isc.EndpointRef {
  EndpointUserProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfile';

  /// Retrieves the authenticated user's Yugmora profile (creating one if it
  /// does not yet exist) together with their assigned application roles.
  _ida.Future<_iivb31wm.UserProfileResponse> getMyProfile() =>
      caller.callServerEndpoint<_iivb31wm.UserProfileResponse>(
        'userProfile',
        'getMyProfile',
        {},
      );

  /// Partially updates [preferredLanguage] and/or [bio] on the authenticated
  /// user's own profile. Ownership is always derived from the session.
  ///
  /// Partial-update semantics:
  /// - Passing `null` preserves the existing stored value for that field.
  /// - Passing an empty or whitespace-only string explicitly clears that field
  ///   to `null`.
  /// - Non-empty [preferredLanguage] values are trimmed, lowercased, and
  ///   validated against the supported codes (`en`, `te`, `hi`, `mr`, `kn`).
  /// - Non-empty [bio] values are trimmed and must be at most 500 characters.
  /// - `updatedAt` is updated only when at least one field actually changes.
  _ida.Future<_iivb31wm.UserProfileResponse> updateMyProfile({
    String? preferredLanguage,
    String? bio,
  }) => caller.callServerEndpoint<_iivb31wm.UserProfileResponse>(
    'userProfile',
    'updateMyProfile',
    {
      'preferredLanguage': preferredLanguage,
      'bio': bio,
    },
  );

  /// Returns the application roles currently assigned to the authenticated user.
  _ida.Future<List<_i1dqz94b.AppRole>> getMyRoles() =>
      caller.callServerEndpoint<List<_i1dqz94b.AppRole>>(
        'userProfile',
        'getMyRoles',
        {},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAi ai = EndpointAi(this);

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointContribution contribution = EndpointContribution(this);

  late final EndpointContributionEvidence contributionEvidence =
      EndpointContributionEvidence(this);

  late final EndpointDiscovery discovery = EndpointDiscovery(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointMedia media = EndpointMedia(this);

  late final EndpointModeration moderation = EndpointModeration(this);

  late final EndpointPlace place = EndpointPlace(this);

  late final EndpointSpeech speech = EndpointSpeech(this);

  late final EndpointSavedStory savedStory = EndpointSavedStory(this);

  late final EndpointStory story = EndpointStory(this);

  late final EndpointUserProfile userProfile = EndpointUserProfile(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'ai': ai,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'contribution': contribution,
    'contributionEvidence': contributionEvidence,
    'discovery': discovery,
    'greeting': greeting,
    'media': media,
    'moderation': moderation,
    'place': place,
    'speech': speech,
    'savedStory': savedStory,
    'story': story,
    'userProfile': userProfile,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
