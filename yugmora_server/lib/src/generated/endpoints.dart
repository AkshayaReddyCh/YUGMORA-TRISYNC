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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:yugmora_server/src/generated/contribution_status.dart'
    as _icur2dfi;
import 'package:yugmora_server/src/generated/credibility_label.dart'
    as _ihaxb6j7;
import 'package:yugmora_server/src/generated/evidence_source_type.dart'
    as _i86udnuu;
import 'package:yugmora_server/src/generated/media_type.dart' as _i6bo2ctd;
import 'package:yugmora_server/src/generated/story_category.dart' as _ipr9vq5v;
import 'package:yugmora_server/src/generated/stt_output_mode.dart' as _i29r1p6s;
import '../ai/ai_endpoint.dart' as _i4qeki52;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../contributions/contribution_endpoint.dart' as _inewxmul;
import '../contributions/contribution_evidence_endpoint.dart' as _iu6zs8lj;
import '../discovery/discovery_endpoint.dart' as _i3lausix;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../media/media_endpoint.dart' as _i9ppd1x8;
import '../moderation/moderation_endpoint.dart' as _icwcy5wq;
import '../places/place_endpoint.dart' as _iyw3o9dp;
import '../speech/speech_endpoint.dart' as _inogyoe8;
import '../stories/saved_story_endpoint.dart' as _izavvhgc;
import '../stories/story_endpoint.dart' as _inz1i3sj;
import '../users/user_profile_endpoint.dart' as _if34b3nc;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'ai': _i4qeki52.AiEndpoint()
        ..initialize(
          server,
          'ai',
          null,
        ),
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'contribution': _inewxmul.ContributionEndpoint()
        ..initialize(
          server,
          'contribution',
          null,
        ),
      'contributionEvidence': _iu6zs8lj.ContributionEvidenceEndpoint()
        ..initialize(
          server,
          'contributionEvidence',
          null,
        ),
      'discovery': _i3lausix.DiscoveryEndpoint()
        ..initialize(
          server,
          'discovery',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'media': _i9ppd1x8.MediaEndpoint()
        ..initialize(
          server,
          'media',
          null,
        ),
      'moderation': _icwcy5wq.ModerationEndpoint()
        ..initialize(
          server,
          'moderation',
          null,
        ),
      'place': _iyw3o9dp.PlaceEndpoint()
        ..initialize(
          server,
          'place',
          null,
        ),
      'speech': _inogyoe8.SpeechEndpoint()
        ..initialize(
          server,
          'speech',
          null,
        ),
      'savedStory': _izavvhgc.SavedStoryEndpoint()
        ..initialize(
          server,
          'savedStory',
          null,
        ),
      'story': _inz1i3sj.StoryEndpoint()
        ..initialize(
          server,
          'story',
          null,
        ),
      'userProfile': _if34b3nc.UserProfileEndpoint()
        ..initialize(
          server,
          'userProfile',
          null,
        ),
    };
    connectors['ai'] = _is.EndpointConnector(
      name: 'ai',
      endpoint: endpoints['ai']!,
      methodConnectors: {
        'summarizeStory': _is.MethodConnector(
          name: 'summarizeStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'languageCode': _is.ParameterDescription(
              name: 'languageCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ai'] as _i4qeki52.AiEndpoint).summarizeStory(
                    session,
                    params['storyId'],
                    languageCode: params['languageCode'],
                  ),
        ),
        'translateStory': _is.MethodConnector(
          name: 'translateStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetLanguage': _is.ParameterDescription(
              name: 'targetLanguage',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ai'] as _i4qeki52.AiEndpoint).translateStory(
                    session,
                    params['storyId'],
                    targetLanguage: params['targetLanguage'],
                  ),
        ),
        'explainPlace': _is.MethodConnector(
          name: 'explainPlace',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'languageCode': _is.ParameterDescription(
              name: 'languageCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'wikimediaTitle': _is.ParameterDescription(
              name: 'wikimediaTitle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'wikimediaLanguageCode': _is.ParameterDescription(
              name: 'wikimediaLanguageCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ai'] as _i4qeki52.AiEndpoint).explainPlace(
                session,
                params['placeId'],
                languageCode: params['languageCode'],
                wikimediaTitle: params['wikimediaTitle'],
                wikimediaLanguageCode: params['wikimediaLanguageCode'],
              ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['contribution'] = _is.EndpointConnector(
      name: 'contribution',
      endpoint: endpoints['contribution']!,
      methodConnectors: {
        'createDraft': _is.MethodConnector(
          name: 'createDraft',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'proposedPlaceName': _is.ParameterDescription(
              name: 'proposedPlaceName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'proposedLatitude': _is.ParameterDescription(
              name: 'proposedLatitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'proposedLongitude': _is.ParameterDescription(
              name: 'proposedLongitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'proposedAddress': _is.ParameterDescription(
              name: 'proposedAddress',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originalContent': _is.ParameterDescription(
              name: 'originalContent',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'originalLanguage': _is.ParameterDescription(
              name: 'originalLanguage',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'proposedCategory': _is.ParameterDescription(
              name: 'proposedCategory',
              type: _is.getType<_ipr9vq5v.StoryCategory>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contribution'] as _inewxmul.ContributionEndpoint)
                      .createDraft(
                        session,
                        placeId: params['placeId'],
                        proposedPlaceName: params['proposedPlaceName'],
                        proposedLatitude: params['proposedLatitude'],
                        proposedLongitude: params['proposedLongitude'],
                        proposedAddress: params['proposedAddress'],
                        title: params['title'],
                        originalContent: params['originalContent'],
                        originalLanguage: params['originalLanguage'],
                        proposedCategory: params['proposedCategory'],
                      ),
        ),
        'updateDraft': _is.MethodConnector(
          name: 'updateDraft',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'expectedVersion': _is.ParameterDescription(
              name: 'expectedVersion',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'proposedPlaceName': _is.ParameterDescription(
              name: 'proposedPlaceName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'proposedLatitude': _is.ParameterDescription(
              name: 'proposedLatitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'proposedLongitude': _is.ParameterDescription(
              name: 'proposedLongitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'proposedAddress': _is.ParameterDescription(
              name: 'proposedAddress',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'originalContent': _is.ParameterDescription(
              name: 'originalContent',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'originalLanguage': _is.ParameterDescription(
              name: 'originalLanguage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'proposedCategory': _is.ParameterDescription(
              name: 'proposedCategory',
              type: _is.getType<_ipr9vq5v.StoryCategory?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contribution'] as _inewxmul.ContributionEndpoint)
                      .updateDraft(
                        session,
                        params['contributionId'],
                        expectedVersion: params['expectedVersion'],
                        placeId: params['placeId'],
                        proposedPlaceName: params['proposedPlaceName'],
                        proposedLatitude: params['proposedLatitude'],
                        proposedLongitude: params['proposedLongitude'],
                        proposedAddress: params['proposedAddress'],
                        title: params['title'],
                        originalContent: params['originalContent'],
                        originalLanguage: params['originalLanguage'],
                        proposedCategory: params['proposedCategory'],
                      ),
        ),
        'submitContribution': _is.MethodConnector(
          name: 'submitContribution',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'expectedVersion': _is.ParameterDescription(
              name: 'expectedVersion',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contribution'] as _inewxmul.ContributionEndpoint)
                      .submitContribution(
                        session,
                        params['contributionId'],
                        expectedVersion: params['expectedVersion'],
                      ),
        ),
        'getMyContributions': _is.MethodConnector(
          name: 'getMyContributions',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_icur2dfi.ContributionStatus?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contribution'] as _inewxmul.ContributionEndpoint)
                      .getMyContributions(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                        status: params['status'],
                      ),
        ),
        'getContributionDetail': _is.MethodConnector(
          name: 'getContributionDetail',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contribution'] as _inewxmul.ContributionEndpoint)
                      .getContributionDetail(
                        session,
                        params['contributionId'],
                      ),
        ),
      },
    );
    connectors['contributionEvidence'] = _is.EndpointConnector(
      name: 'contributionEvidence',
      endpoint: endpoints['contributionEvidence']!,
      methodConnectors: {
        'addEvidence': _is.MethodConnector(
          name: 'addEvidence',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sourceType': _is.ParameterDescription(
              name: 'sourceType',
              type: _is.getType<_i86udnuu.EvidenceSourceType>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'url': _is.ParameterDescription(
              name: 'url',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'authorOrPublisher': _is.ParameterDescription(
              name: 'authorOrPublisher',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'excerpt': _is.ParameterDescription(
              name: 'excerpt',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'licenseNote': _is.ParameterDescription(
              name: 'licenseNote',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'mediaAssetId': _is.ParameterDescription(
              name: 'mediaAssetId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contributionEvidence']
                          as _iu6zs8lj.ContributionEvidenceEndpoint)
                      .addEvidence(
                        session,
                        params['contributionId'],
                        sourceType: params['sourceType'],
                        title: params['title'],
                        url: params['url'],
                        authorOrPublisher: params['authorOrPublisher'],
                        excerpt: params['excerpt'],
                        licenseNote: params['licenseNote'],
                        mediaAssetId: params['mediaAssetId'],
                      ),
        ),
        'removeEvidence': _is.MethodConnector(
          name: 'removeEvidence',
          params: {
            'evidenceId': _is.ParameterDescription(
              name: 'evidenceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contributionEvidence']
                          as _iu6zs8lj.ContributionEvidenceEndpoint)
                      .removeEvidence(
                        session,
                        params['evidenceId'],
                      ),
        ),
      },
    );
    connectors['discovery'] = _is.EndpointConnector(
      name: 'discovery',
      endpoint: endpoints['discovery']!,
      methodConnectors: {
        'searchNearbyGooglePlaces': _is.MethodConnector(
          name: 'searchNearbyGooglePlaces',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'includedTypes': _is.ParameterDescription(
              name: 'includedTypes',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'maxResultCount': _is.ParameterDescription(
              name: 'maxResultCount',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .searchNearbyGooglePlaces(
                    session,
                    params['latitude'],
                    params['longitude'],
                    radiusMeters: params['radiusMeters'],
                    includedTypes: params['includedTypes'],
                    maxResultCount: params['maxResultCount'],
                  ),
        ),
        'searchGooglePlacesByText': _is.MethodConnector(
          name: 'searchGooglePlacesByText',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'maxResultCount': _is.ParameterDescription(
              name: 'maxResultCount',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .searchGooglePlacesByText(
                    session,
                    params['query'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    radiusMeters: params['radiusMeters'],
                    maxResultCount: params['maxResultCount'],
                  ),
        ),
        'getGooglePlaceDetails': _is.MethodConnector(
          name: 'getGooglePlaceDetails',
          params: {
            'googlePlaceId': _is.ParameterDescription(
              name: 'googlePlaceId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .getGooglePlaceDetails(
                    session,
                    params['googlePlaceId'],
                  ),
        ),
        'searchWikimediaArticles': _is.MethodConnector(
          name: 'searchWikimediaArticles',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'languageCode': _is.ParameterDescription(
              name: 'languageCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .searchWikimediaArticles(
                    session,
                    params['query'],
                    languageCode: params['languageCode'],
                    limit: params['limit'],
                  ),
        ),
        'getWikimediaArticleSummary': _is.MethodConnector(
          name: 'getWikimediaArticleSummary',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'languageCode': _is.ParameterDescription(
              name: 'languageCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .getWikimediaArticleSummary(
                    session,
                    params['title'],
                    languageCode: params['languageCode'],
                  ),
        ),
        'associateGooglePlaceWithJagathi': _is.MethodConnector(
          name: 'associateGooglePlaceWithJagathi',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'googlePlaceId': _is.ParameterDescription(
              name: 'googlePlaceId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .associateGooglePlaceWithJagathi(
                    session,
                    params['placeId'],
                    params['googlePlaceId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['media'] = _is.EndpointConnector(
      name: 'media',
      endpoint: endpoints['media']!,
      methodConnectors: {
        'requestUpload': _is.MethodConnector(
          name: 'requestUpload',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'mediaType': _is.ParameterDescription(
              name: 'mediaType',
              type: _is.getType<_i6bo2ctd.MediaType>(),
              nullable: false,
            ),
            'originalFilename': _is.ParameterDescription(
              name: 'originalFilename',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'byteSize': _is.ParameterDescription(
              name: 'byteSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'durationSeconds': _is.ParameterDescription(
              name: 'durationSeconds',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'caption': _is.ParameterDescription(
              name: 'caption',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['media'] as _i9ppd1x8.MediaEndpoint).requestUpload(
                    session,
                    params['contributionId'],
                    mediaType: params['mediaType'],
                    originalFilename: params['originalFilename'],
                    mimeType: params['mimeType'],
                    byteSize: params['byteSize'],
                    durationSeconds: params['durationSeconds'],
                    caption: params['caption'],
                  ),
        ),
        'finalizeUpload': _is.MethodConnector(
          name: 'finalizeUpload',
          params: {
            'mediaAssetId': _is.ParameterDescription(
              name: 'mediaAssetId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['media'] as _i9ppd1x8.MediaEndpoint)
                  .finalizeUpload(
                    session,
                    params['mediaAssetId'],
                  ),
        ),
        'removeMedia': _is.MethodConnector(
          name: 'removeMedia',
          params: {
            'mediaAssetId': _is.ParameterDescription(
              name: 'mediaAssetId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['media'] as _i9ppd1x8.MediaEndpoint).removeMedia(
                    session,
                    params['mediaAssetId'],
                  ),
        ),
        'getDownloadUrl': _is.MethodConnector(
          name: 'getDownloadUrl',
          params: {
            'mediaAssetId': _is.ParameterDescription(
              name: 'mediaAssetId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['media'] as _i9ppd1x8.MediaEndpoint)
                  .getDownloadUrl(
                    session,
                    params['mediaAssetId'],
                  ),
        ),
      },
    );
    connectors['moderation'] = _is.EndpointConnector(
      name: 'moderation',
      endpoint: endpoints['moderation']!,
      methodConnectors: {
        'listPendingContributions': _is.MethodConnector(
          name: 'listPendingContributions',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _icwcy5wq.ModerationEndpoint)
                      .listPendingContributions(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getContributionForReview': _is.MethodConnector(
          name: 'getContributionForReview',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _icwcy5wq.ModerationEndpoint)
                      .getContributionForReview(
                        session,
                        params['contributionId'],
                      ),
        ),
        'approveContribution': _is.MethodConnector(
          name: 'approveContribution',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'expectedVersion': _is.ParameterDescription(
              name: 'expectedVersion',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'credibilityLabel': _is.ParameterDescription(
              name: 'credibilityLabel',
              type: _is.getType<_ihaxb6j7.CredibilityLabel>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _icwcy5wq.ModerationEndpoint)
                      .approveContribution(
                        session,
                        params['contributionId'],
                        expectedVersion: params['expectedVersion'],
                        credibilityLabel: params['credibilityLabel'],
                        reason: params['reason'],
                      ),
        ),
        'rejectContribution': _is.MethodConnector(
          name: 'rejectContribution',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'expectedVersion': _is.ParameterDescription(
              name: 'expectedVersion',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _icwcy5wq.ModerationEndpoint)
                      .rejectContribution(
                        session,
                        params['contributionId'],
                        expectedVersion: params['expectedVersion'],
                        reason: params['reason'],
                      ),
        ),
        'requestChanges': _is.MethodConnector(
          name: 'requestChanges',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'expectedVersion': _is.ParameterDescription(
              name: 'expectedVersion',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _icwcy5wq.ModerationEndpoint)
                      .requestChanges(
                        session,
                        params['contributionId'],
                        expectedVersion: params['expectedVersion'],
                        reason: params['reason'],
                      ),
        ),
        'getModerationHistory': _is.MethodConnector(
          name: 'getModerationHistory',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['moderation'] as _icwcy5wq.ModerationEndpoint)
                      .getModerationHistory(
                        session,
                        params['contributionId'],
                      ),
        ),
      },
    );
    connectors['place'] = _is.EndpointConnector(
      name: 'place',
      endpoint: endpoints['place']!,
      methodConnectors: {
        'discoverPlaces': _is.MethodConnector(
          name: 'discoverPlaces',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'radiusKm': _is.ParameterDescription(
              name: 'radiusKm',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _iyw3o9dp.PlaceEndpoint)
                  .discoverPlaces(
                    session,
                    limit: params['limit'],
                    offset: params['offset'],
                    search: params['search'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    radiusKm: params['radiusKm'],
                  ),
        ),
        'getPlaceDetails': _is.MethodConnector(
          name: 'getPlaceDetails',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['place'] as _iyw3o9dp.PlaceEndpoint)
                  .getPlaceDetails(
                    session,
                    params['placeId'],
                  ),
        ),
      },
    );
    connectors['speech'] = _is.EndpointConnector(
      name: 'speech',
      endpoint: endpoints['speech']!,
      methodConnectors: {
        'transcribeContributionAudio': _is.MethodConnector(
          name: 'transcribeContributionAudio',
          params: {
            'contributionId': _is.ParameterDescription(
              name: 'contributionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'audioMediaAssetId': _is.ParameterDescription(
              name: 'audioMediaAssetId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'languageCode': _is.ParameterDescription(
              name: 'languageCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'outputMode': _is.ParameterDescription(
              name: 'outputMode',
              type: _is.getType<_i29r1p6s.SttOutputMode?>(),
              nullable: true,
            ),
            'autoDetectLanguage': _is.ParameterDescription(
              name: 'autoDetectLanguage',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'keyTerms': _is.ParameterDescription(
              name: 'keyTerms',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['speech'] as _inogyoe8.SpeechEndpoint)
                  .transcribeContributionAudio(
                    session,
                    params['contributionId'],
                    params['audioMediaAssetId'],
                    languageCode: params['languageCode'],
                    outputMode: params['outputMode'],
                    autoDetectLanguage: params['autoDetectLanguage'],
                    keyTerms: params['keyTerms'],
                  ),
        ),
        'saveTranscriptReview': _is.MethodConnector(
          name: 'saveTranscriptReview',
          params: {
            'transcriptId': _is.ParameterDescription(
              name: 'transcriptId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reviewedTranscript': _is.ParameterDescription(
              name: 'reviewedTranscript',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['speech'] as _inogyoe8.SpeechEndpoint)
                  .saveTranscriptReview(
                    session,
                    params['transcriptId'],
                    params['reviewedTranscript'],
                  ),
        ),
        'narrateApprovedStory': _is.MethodConnector(
          name: 'narrateApprovedStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'languageCode': _is.ParameterDescription(
              name: 'languageCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'voice': _is.ParameterDescription(
              name: 'voice',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['speech'] as _inogyoe8.SpeechEndpoint)
                  .narrateApprovedStory(
                    session,
                    params['storyId'],
                    languageCode: params['languageCode'],
                    voice: params['voice'],
                  ),
        ),
      },
    );
    connectors['savedStory'] = _is.EndpointConnector(
      name: 'savedStory',
      endpoint: endpoints['savedStory']!,
      methodConnectors: {
        'saveStory': _is.MethodConnector(
          name: 'saveStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['savedStory'] as _izavvhgc.SavedStoryEndpoint)
                      .saveStory(
                        session,
                        params['storyId'],
                      ),
        ),
        'unsaveStory': _is.MethodConnector(
          name: 'unsaveStory',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['savedStory'] as _izavvhgc.SavedStoryEndpoint)
                      .unsaveStory(
                        session,
                        params['storyId'],
                      ),
        ),
        'listSavedStories': _is.MethodConnector(
          name: 'listSavedStories',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['savedStory'] as _izavvhgc.SavedStoryEndpoint)
                      .listSavedStories(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
      },
    );
    connectors['story'] = _is.EndpointConnector(
      name: 'story',
      endpoint: endpoints['story']!,
      methodConnectors: {
        'getStoriesForPlace': _is.MethodConnector(
          name: 'getStoriesForPlace',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ipr9vq5v.StoryCategory?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _inz1i3sj.StoryEndpoint)
                  .getStoriesForPlace(
                    session,
                    params['placeId'],
                    limit: params['limit'],
                    offset: params['offset'],
                    category: params['category'],
                  ),
        ),
        'getStoryDetails': _is.MethodConnector(
          name: 'getStoryDetails',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _inz1i3sj.StoryEndpoint)
                  .getStoryDetails(
                    session,
                    params['storyId'],
                  ),
        ),
        'getStoryDetailWithProvenance': _is.MethodConnector(
          name: 'getStoryDetailWithProvenance',
          params: {
            'storyId': _is.ParameterDescription(
              name: 'storyId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _inz1i3sj.StoryEndpoint)
                  .getStoryDetailWithProvenance(
                    session,
                    params['storyId'],
                  ),
        ),
        'getPublicStoryMediaUrl': _is.MethodConnector(
          name: 'getPublicStoryMediaUrl',
          params: {
            'mediaAssetId': _is.ParameterDescription(
              name: 'mediaAssetId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['story'] as _inz1i3sj.StoryEndpoint)
                  .getPublicStoryMediaUrl(
                    session,
                    params['mediaAssetId'],
                  ),
        ),
      },
    );
    connectors['userProfile'] = _is.EndpointConnector(
      name: 'userProfile',
      endpoint: endpoints['userProfile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _if34b3nc.UserProfileEndpoint)
                      .getMyProfile(session),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'preferredLanguage': _is.ParameterDescription(
              name: 'preferredLanguage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _if34b3nc.UserProfileEndpoint)
                      .updateMyProfile(
                        session,
                        preferredLanguage: params['preferredLanguage'],
                        bio: params['bio'],
                      ),
        ),
        'getMyRoles': _is.MethodConnector(
          name: 'getMyRoles',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _if34b3nc.UserProfileEndpoint)
                      .getMyRoles(session),
        ),
      },
    );
  }
}
