/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:yugmora_server/src/generated/app_role.dart' as _ir47k9u1;
import 'package:yugmora_server/src/generated/external_google_place.dart'
    as _i2psgau6;
import 'package:yugmora_server/src/generated/moderation_record.dart'
    as _i2olv5gs;
import 'package:yugmora_server/src/generated/wikimedia_search_hit.dart'
    as _iu1euj78;
import 'api_exception.dart' as _iozummgq;
import 'app_role.dart' as _iiuiw5y4;
import 'contribution.dart' as _i8kiw42q;
import 'contribution_detail.dart' as _is1gq3fi;
import 'contribution_evidence.dart' as _ist7m0j5;
import 'contribution_page.dart' as _ij2z7vil;
import 'contribution_status.dart' as _isk14qc9;
import 'contribution_transcript.dart' as _ihbt09s3;
import 'credibility_label.dart' as _ikmt34nj;
import 'evidence_source_type.dart' as _ih7exmaf;
import 'external_google_place.dart' as _im25aej4;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'media_asset.dart' as _ivzdqkik;
import 'media_type.dart' as _irb89da8;
import 'media_upload_ticket.dart' as _iu821fma;
import 'moderation_action.dart' as _isprad2t;
import 'moderation_decision_result.dart' as _i6cxm7hv;
import 'moderation_record.dart' as _ihchegt6;
import 'place.dart' as _isaqapjx;
import 'place_explanation_response.dart' as _iq2ie01q;
import 'place_page.dart' as _im2g8iby;
import 'saved_story.dart' as _ikkb4c8s;
import 'saved_story_item.dart' as _i1uldhjk;
import 'saved_story_page.dart' as _iz5zk38j;
import 'story.dart' as _ixuwv6na;
import 'story_category.dart' as _igjb5au9;
import 'story_detail.dart' as _iw4wvxhd;
import 'story_narration_response.dart' as _io58o110;
import 'story_page.dart' as _iwi8z86p;
import 'story_source.dart' as _iicv6qf0;
import 'story_summary_response.dart' as _it78hhs2;
import 'story_translation_response.dart' as _icnrzz3t;
import 'stt_output_mode.dart' as _ify487nq;
import 'transcript_status.dart' as _iymakspx;
import 'upload_status.dart' as _i39bxglh;
import 'user_profile_response.dart' as _id08z5nt;
import 'user_role.dart' as _ir0y0iu6;
import 'wikimedia_article_summary.dart' as _ig196cwg;
import 'wikimedia_search_hit.dart' as _i4gawl3v;
import 'yugmora_user_profile.dart' as _ifleogx1;
export 'api_exception.dart';
export 'app_role.dart';
export 'contribution.dart';
export 'contribution_detail.dart';
export 'contribution_evidence.dart';
export 'contribution_page.dart';
export 'contribution_status.dart';
export 'contribution_transcript.dart';
export 'credibility_label.dart';
export 'evidence_source_type.dart';
export 'external_google_place.dart';
export 'greetings/greeting.dart';
export 'media_asset.dart';
export 'media_type.dart';
export 'media_upload_ticket.dart';
export 'moderation_action.dart';
export 'moderation_decision_result.dart';
export 'moderation_record.dart';
export 'place.dart';
export 'place_explanation_response.dart';
export 'place_page.dart';
export 'saved_story.dart';
export 'saved_story_item.dart';
export 'saved_story_page.dart';
export 'story.dart';
export 'story_category.dart';
export 'story_detail.dart';
export 'story_narration_response.dart';
export 'story_page.dart';
export 'story_source.dart';
export 'story_summary_response.dart';
export 'story_translation_response.dart';
export 'stt_output_mode.dart';
export 'transcript_status.dart';
export 'upload_status.dart';
export 'user_profile_response.dart';
export 'user_role.dart';
export 'wikimedia_article_summary.dart';
export 'wikimedia_search_hit.dart';
export 'yugmora_user_profile.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iozummgq.ApiException>,
          _is.getType<_iiuiw5y4.AppRole>,
          _is.getType<_i8kiw42q.Contribution>,
          _is.getType<_is1gq3fi.ContributionDetail>,
          _is.getType<_ist7m0j5.ContributionEvidence>,
          _is.getType<_ij2z7vil.ContributionPage>,
          _is.getType<_isk14qc9.ContributionStatus>,
          _is.getType<_ihbt09s3.ContributionTranscript>,
          _is.getType<_ikmt34nj.CredibilityLabel>,
          _is.getType<_ih7exmaf.EvidenceSourceType>,
          _is.getType<_im25aej4.ExternalGooglePlace>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ivzdqkik.MediaAsset>,
          _is.getType<_irb89da8.MediaType>,
          _is.getType<_iu821fma.MediaUploadTicket>,
          _is.getType<_isprad2t.ModerationAction>,
          _is.getType<_i6cxm7hv.ModerationDecisionResult>,
          _is.getType<_ihchegt6.ModerationRecord>,
          _is.getType<_isaqapjx.Place>,
          _is.getType<_iq2ie01q.PlaceExplanationResponse>,
          _is.getType<_im2g8iby.PlacePage>,
          _is.getType<_ikkb4c8s.SavedStory>,
          _is.getType<_i1uldhjk.SavedStoryItem>,
          _is.getType<_iz5zk38j.SavedStoryPage>,
          _is.getType<_ixuwv6na.Story>,
          _is.getType<_igjb5au9.StoryCategory>,
          _is.getType<_iw4wvxhd.StoryDetail>,
          _is.getType<_io58o110.StoryNarrationResponse>,
          _is.getType<_iwi8z86p.StoryPage>,
          _is.getType<_iicv6qf0.StorySource>,
          _is.getType<_it78hhs2.StorySummaryResponse>,
          _is.getType<_icnrzz3t.StoryTranslationResponse>,
          _is.getType<_ify487nq.SttOutputMode>,
          _is.getType<_iymakspx.TranscriptStatus>,
          _is.getType<_i39bxglh.UploadStatus>,
          _is.getType<_id08z5nt.UserProfileResponse>,
          _is.getType<_ir0y0iu6.UserRole>,
          _is.getType<_ig196cwg.WikimediaArticleSummary>,
          _is.getType<_i4gawl3v.WikimediaSearchHit>,
          _is.getType<_ifleogx1.YugmoraUserProfile>,
          _is.getType<_iozummgq.ApiException?>,
          _is.getType<_iiuiw5y4.AppRole?>,
          _is.getType<_i8kiw42q.Contribution?>,
          _is.getType<_is1gq3fi.ContributionDetail?>,
          _is.getType<_ist7m0j5.ContributionEvidence?>,
          _is.getType<_ij2z7vil.ContributionPage?>,
          _is.getType<_isk14qc9.ContributionStatus?>,
          _is.getType<_ihbt09s3.ContributionTranscript?>,
          _is.getType<_ikmt34nj.CredibilityLabel?>,
          _is.getType<_ih7exmaf.EvidenceSourceType?>,
          _is.getType<_im25aej4.ExternalGooglePlace?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ivzdqkik.MediaAsset?>,
          _is.getType<_irb89da8.MediaType?>,
          _is.getType<_iu821fma.MediaUploadTicket?>,
          _is.getType<_isprad2t.ModerationAction?>,
          _is.getType<_i6cxm7hv.ModerationDecisionResult?>,
          _is.getType<_ihchegt6.ModerationRecord?>,
          _is.getType<_isaqapjx.Place?>,
          _is.getType<_iq2ie01q.PlaceExplanationResponse?>,
          _is.getType<_im2g8iby.PlacePage?>,
          _is.getType<_ikkb4c8s.SavedStory?>,
          _is.getType<_i1uldhjk.SavedStoryItem?>,
          _is.getType<_iz5zk38j.SavedStoryPage?>,
          _is.getType<_ixuwv6na.Story?>,
          _is.getType<_igjb5au9.StoryCategory?>,
          _is.getType<_iw4wvxhd.StoryDetail?>,
          _is.getType<_io58o110.StoryNarrationResponse?>,
          _is.getType<_iwi8z86p.StoryPage?>,
          _is.getType<_iicv6qf0.StorySource?>,
          _is.getType<_it78hhs2.StorySummaryResponse?>,
          _is.getType<_icnrzz3t.StoryTranslationResponse?>,
          _is.getType<_ify487nq.SttOutputMode?>,
          _is.getType<_iymakspx.TranscriptStatus?>,
          _is.getType<_i39bxglh.UploadStatus?>,
          _is.getType<_id08z5nt.UserProfileResponse?>,
          _is.getType<_ir0y0iu6.UserRole?>,
          _is.getType<_ig196cwg.WikimediaArticleSummary?>,
          _is.getType<_i4gawl3v.WikimediaSearchHit?>,
          _is.getType<_ifleogx1.YugmoraUserProfile?>,
          _is.getType<List<_ist7m0j5.ContributionEvidence>>,
          _is.getType<List<_ivzdqkik.MediaAsset>>,
          _is.getType<List<_ihbt09s3.ContributionTranscript>>,
          _is.getType<List<_i8kiw42q.Contribution>>,
          _is.getType<List<String>>,
          _is.getType<List<int>>,
          _is.getType<List<_isaqapjx.Place>>,
          _is.getType<List<_i1uldhjk.SavedStoryItem>>,
          _is.getType<List<_iicv6qf0.StorySource>>,
          _is.getType<List<_ixuwv6na.Story>>,
          _is.getType<List<_iiuiw5y4.AppRole>>,
          _is.getType<List<_i2psgau6.ExternalGooglePlace>>,
          _is.getType<List<String>>,
          _is.getType<List<String>?>,
          _is.getType<List<_iu1euj78.WikimediaSearchHit>>,
          _is.getType<List<_i2olv5gs.ModerationRecord>>,
          _is.getType<List<_ir47k9u1.AppRole>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'ApiException',
          'AppRole',
          'Contribution',
          'ContributionDetail',
          'ContributionEvidence',
          'ContributionPage',
          'ContributionStatus',
          'ContributionTranscript',
          'CredibilityLabel',
          'EvidenceSourceType',
          'ExternalGooglePlace',
          'Greeting',
          'MediaAsset',
          'MediaType',
          'MediaUploadTicket',
          'ModerationAction',
          'ModerationDecisionResult',
          'ModerationRecord',
          'Place',
          'PlaceExplanationResponse',
          'PlacePage',
          'SavedStory',
          'SavedStoryItem',
          'SavedStoryPage',
          'Story',
          'StoryCategory',
          'StoryDetail',
          'StoryNarrationResponse',
          'StoryPage',
          'StorySource',
          'StorySummaryResponse',
          'StoryTranslationResponse',
          'SttOutputMode',
          'TranscriptStatus',
          'UploadStatus',
          'UserProfileResponse',
          'UserRole',
          'WikimediaArticleSummary',
          'WikimediaSearchHit',
          'YugmoraUserProfile',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'contribution_evidence',
      dartName: 'ContributionEvidence',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'contributionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sourceType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EvidenceSourceType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'url',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'authorOrPublisher',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'excerpt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'licenseNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mediaAssetId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'contribution_evidence_fk_0',
          columns: ['contributionId'],
          referenceTable: 'contributions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'contribution_evidence_fk_1',
          columns: ['mediaAssetId'],
          referenceTable: 'media_assets',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'contribution_evidence_contribution_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contributionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'contribution_evidence_media_asset_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'mediaAssetId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'contribution_transcripts',
      dartName: 'ContributionTranscript',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'contributionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'audioMediaAssetId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'languageCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'provider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TranscriptStatus',
        ),
        _isp.ColumnDefinition(
          name: 'rawTranscript',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reviewedTranscript',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'detectedLanguageCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'providerRequestId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'errorMessage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'reviewedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'contribution_transcripts_fk_0',
          columns: ['contributionId'],
          referenceTable: 'contributions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'contribution_transcripts_fk_1',
          columns: ['audioMediaAssetId'],
          referenceTable: 'media_assets',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'contribution_transcripts_pair_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contributionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'audioMediaAssetId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'contribution_transcripts_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'contributions',
      dartName: 'Contribution',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'contributorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'placeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'proposedPlaceName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'proposedLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'proposedLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'proposedAddress',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originalContent',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'originalLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'proposedCategory',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StoryCategory',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContributionStatus',
        ),
        _isp.ColumnDefinition(
          name: 'publishedStoryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'version',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'contributions_fk_0',
          columns: ['contributorUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'contributions_fk_1',
          columns: ['placeId'],
          referenceTable: 'places',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'contributions_fk_2',
          columns: ['publishedStoryId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'contributions_contributor_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contributorUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'contributions_place_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'placeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'contributions_status_submitted_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submittedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'media_assets',
      dartName: 'MediaAsset',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'contributionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'storageId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mediaType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MediaType',
        ),
        _isp.ColumnDefinition(
          name: 'originalFilename',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mimeType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'byteSize',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'durationSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'uploadStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UploadStatus',
        ),
        _isp.ColumnDefinition(
          name: 'caption',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'media_assets_fk_0',
          columns: ['ownerUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'media_assets_fk_1',
          columns: ['contributionId'],
          referenceTable: 'contributions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'media_assets_fk_2',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'media_assets_storage_path_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storagePath',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'media_assets_contribution_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contributionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'media_assets_story_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'media_assets_owner_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'uploadStatus',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'moderation_records',
      dartName: 'ModerationRecord',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'contributionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'moderatorUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ModerationAction',
        ),
        _isp.ColumnDefinition(
          name: 'previousStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContributionStatus',
        ),
        _isp.ColumnDefinition(
          name: 'newStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContributionStatus',
        ),
        _isp.ColumnDefinition(
          name: 'assignedCredibilityLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:CredibilityLabel?',
        ),
        _isp.ColumnDefinition(
          name: 'publishedStoryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'moderation_records_fk_0',
          columns: ['contributionId'],
          referenceTable: 'contributions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'moderation_records_fk_1',
          columns: ['moderatorUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'moderation_records_fk_2',
          columns: ['publishedStoryId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'moderation_records_contribution_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contributionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'moderation_records_moderator_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'moderatorUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'places',
      dartName: 'Place',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'address',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'externalGooglePlaceId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'places_lat_lng_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'places_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'places_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'places_google_place_id_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'externalGooglePlaceId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'saved_stories',
      dartName: 'SavedStory',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'saved_stories_fk_0',
          columns: ['userId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'saved_stories_fk_1',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'saved_stories_user_story_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'saved_stories_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'stories',
      dartName: 'Story',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'placeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StoryCategory',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'credibilityLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CredibilityLabel',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'stories_fk_0',
          columns: ['placeId'],
          referenceTable: 'places',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'stories_place_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'placeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'stories_place_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'placeId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'stories_credibility_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'credibilityLabel',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'story_sources',
      dartName: 'StorySource',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storyId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'contributionEvidenceId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EvidenceSourceType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'url',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'authorOrPublisher',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'excerpt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'licenseNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mediaAssetId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'story_sources_fk_0',
          columns: ['storyId'],
          referenceTable: 'stories',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'story_sources_fk_1',
          columns: ['contributionEvidenceId'],
          referenceTable: 'contribution_evidence',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'story_sources_fk_2',
          columns: ['mediaAssetId'],
          referenceTable: 'media_assets',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'story_sources_story_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'story_sources_story_evidence_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storyId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'contributionEvidenceId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_roles',
      dartName: 'UserRole',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppRole',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_roles_fk_0',
          columns: ['userId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_roles_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_roles_user_role_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'role',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_roles_role_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'role',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'yugmora_user_profiles',
      dartName: 'YugmoraUserProfile',
      schema: 'public',
      module: 'yugmora',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'preferredLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'yugmora_user_profiles_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'yugmora_user_profiles_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iozummgq.ApiException) {
      return _iozummgq.ApiException.fromJson(data) as T;
    }
    if (t == _iiuiw5y4.AppRole) {
      return _iiuiw5y4.AppRole.fromJson(data) as T;
    }
    if (t == _i8kiw42q.Contribution) {
      return _i8kiw42q.Contribution.fromJson(data) as T;
    }
    if (t == _is1gq3fi.ContributionDetail) {
      return _is1gq3fi.ContributionDetail.fromJson(data) as T;
    }
    if (t == _ist7m0j5.ContributionEvidence) {
      return _ist7m0j5.ContributionEvidence.fromJson(data) as T;
    }
    if (t == _ij2z7vil.ContributionPage) {
      return _ij2z7vil.ContributionPage.fromJson(data) as T;
    }
    if (t == _isk14qc9.ContributionStatus) {
      return _isk14qc9.ContributionStatus.fromJson(data) as T;
    }
    if (t == _ihbt09s3.ContributionTranscript) {
      return _ihbt09s3.ContributionTranscript.fromJson(data) as T;
    }
    if (t == _ikmt34nj.CredibilityLabel) {
      return _ikmt34nj.CredibilityLabel.fromJson(data) as T;
    }
    if (t == _ih7exmaf.EvidenceSourceType) {
      return _ih7exmaf.EvidenceSourceType.fromJson(data) as T;
    }
    if (t == _im25aej4.ExternalGooglePlace) {
      return _im25aej4.ExternalGooglePlace.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ivzdqkik.MediaAsset) {
      return _ivzdqkik.MediaAsset.fromJson(data) as T;
    }
    if (t == _irb89da8.MediaType) {
      return _irb89da8.MediaType.fromJson(data) as T;
    }
    if (t == _iu821fma.MediaUploadTicket) {
      return _iu821fma.MediaUploadTicket.fromJson(data) as T;
    }
    if (t == _isprad2t.ModerationAction) {
      return _isprad2t.ModerationAction.fromJson(data) as T;
    }
    if (t == _i6cxm7hv.ModerationDecisionResult) {
      return _i6cxm7hv.ModerationDecisionResult.fromJson(data) as T;
    }
    if (t == _ihchegt6.ModerationRecord) {
      return _ihchegt6.ModerationRecord.fromJson(data) as T;
    }
    if (t == _isaqapjx.Place) {
      return _isaqapjx.Place.fromJson(data) as T;
    }
    if (t == _iq2ie01q.PlaceExplanationResponse) {
      return _iq2ie01q.PlaceExplanationResponse.fromJson(data) as T;
    }
    if (t == _im2g8iby.PlacePage) {
      return _im2g8iby.PlacePage.fromJson(data) as T;
    }
    if (t == _ikkb4c8s.SavedStory) {
      return _ikkb4c8s.SavedStory.fromJson(data) as T;
    }
    if (t == _i1uldhjk.SavedStoryItem) {
      return _i1uldhjk.SavedStoryItem.fromJson(data) as T;
    }
    if (t == _iz5zk38j.SavedStoryPage) {
      return _iz5zk38j.SavedStoryPage.fromJson(data) as T;
    }
    if (t == _ixuwv6na.Story) {
      return _ixuwv6na.Story.fromJson(data) as T;
    }
    if (t == _igjb5au9.StoryCategory) {
      return _igjb5au9.StoryCategory.fromJson(data) as T;
    }
    if (t == _iw4wvxhd.StoryDetail) {
      return _iw4wvxhd.StoryDetail.fromJson(data) as T;
    }
    if (t == _io58o110.StoryNarrationResponse) {
      return _io58o110.StoryNarrationResponse.fromJson(data) as T;
    }
    if (t == _iwi8z86p.StoryPage) {
      return _iwi8z86p.StoryPage.fromJson(data) as T;
    }
    if (t == _iicv6qf0.StorySource) {
      return _iicv6qf0.StorySource.fromJson(data) as T;
    }
    if (t == _it78hhs2.StorySummaryResponse) {
      return _it78hhs2.StorySummaryResponse.fromJson(data) as T;
    }
    if (t == _icnrzz3t.StoryTranslationResponse) {
      return _icnrzz3t.StoryTranslationResponse.fromJson(data) as T;
    }
    if (t == _ify487nq.SttOutputMode) {
      return _ify487nq.SttOutputMode.fromJson(data) as T;
    }
    if (t == _iymakspx.TranscriptStatus) {
      return _iymakspx.TranscriptStatus.fromJson(data) as T;
    }
    if (t == _i39bxglh.UploadStatus) {
      return _i39bxglh.UploadStatus.fromJson(data) as T;
    }
    if (t == _id08z5nt.UserProfileResponse) {
      return _id08z5nt.UserProfileResponse.fromJson(data) as T;
    }
    if (t == _ir0y0iu6.UserRole) {
      return _ir0y0iu6.UserRole.fromJson(data) as T;
    }
    if (t == _ig196cwg.WikimediaArticleSummary) {
      return _ig196cwg.WikimediaArticleSummary.fromJson(data) as T;
    }
    if (t == _i4gawl3v.WikimediaSearchHit) {
      return _i4gawl3v.WikimediaSearchHit.fromJson(data) as T;
    }
    if (t == _ifleogx1.YugmoraUserProfile) {
      return _ifleogx1.YugmoraUserProfile.fromJson(data) as T;
    }
    if (t == _is.getType<_iozummgq.ApiException?>()) {
      return (data != null ? _iozummgq.ApiException.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiuiw5y4.AppRole?>()) {
      return (data != null ? _iiuiw5y4.AppRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8kiw42q.Contribution?>()) {
      return (data != null ? _i8kiw42q.Contribution.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_is1gq3fi.ContributionDetail?>()) {
      return (data != null ? _is1gq3fi.ContributionDetail.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ist7m0j5.ContributionEvidence?>()) {
      return (data != null
              ? _ist7m0j5.ContributionEvidence.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ij2z7vil.ContributionPage?>()) {
      return (data != null ? _ij2z7vil.ContributionPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isk14qc9.ContributionStatus?>()) {
      return (data != null ? _isk14qc9.ContributionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihbt09s3.ContributionTranscript?>()) {
      return (data != null
              ? _ihbt09s3.ContributionTranscript.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikmt34nj.CredibilityLabel?>()) {
      return (data != null ? _ikmt34nj.CredibilityLabel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih7exmaf.EvidenceSourceType?>()) {
      return (data != null ? _ih7exmaf.EvidenceSourceType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im25aej4.ExternalGooglePlace?>()) {
      return (data != null
              ? _im25aej4.ExternalGooglePlace.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivzdqkik.MediaAsset?>()) {
      return (data != null ? _ivzdqkik.MediaAsset.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irb89da8.MediaType?>()) {
      return (data != null ? _irb89da8.MediaType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iu821fma.MediaUploadTicket?>()) {
      return (data != null ? _iu821fma.MediaUploadTicket.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isprad2t.ModerationAction?>()) {
      return (data != null ? _isprad2t.ModerationAction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6cxm7hv.ModerationDecisionResult?>()) {
      return (data != null
              ? _i6cxm7hv.ModerationDecisionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihchegt6.ModerationRecord?>()) {
      return (data != null ? _ihchegt6.ModerationRecord.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq2ie01q.PlaceExplanationResponse?>()) {
      return (data != null
              ? _iq2ie01q.PlaceExplanationResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im2g8iby.PlacePage?>()) {
      return (data != null ? _im2g8iby.PlacePage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikkb4c8s.SavedStory?>()) {
      return (data != null ? _ikkb4c8s.SavedStory.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1uldhjk.SavedStoryItem?>()) {
      return (data != null ? _i1uldhjk.SavedStoryItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iz5zk38j.SavedStoryPage?>()) {
      return (data != null ? _iz5zk38j.SavedStoryPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ixuwv6na.Story?>()) {
      return (data != null ? _ixuwv6na.Story.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_igjb5au9.StoryCategory?>()) {
      return (data != null ? _igjb5au9.StoryCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iw4wvxhd.StoryDetail?>()) {
      return (data != null ? _iw4wvxhd.StoryDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_io58o110.StoryNarrationResponse?>()) {
      return (data != null
              ? _io58o110.StoryNarrationResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwi8z86p.StoryPage?>()) {
      return (data != null ? _iwi8z86p.StoryPage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iicv6qf0.StorySource?>()) {
      return (data != null ? _iicv6qf0.StorySource.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_it78hhs2.StorySummaryResponse?>()) {
      return (data != null
              ? _it78hhs2.StorySummaryResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icnrzz3t.StoryTranslationResponse?>()) {
      return (data != null
              ? _icnrzz3t.StoryTranslationResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ify487nq.SttOutputMode?>()) {
      return (data != null ? _ify487nq.SttOutputMode.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iymakspx.TranscriptStatus?>()) {
      return (data != null ? _iymakspx.TranscriptStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i39bxglh.UploadStatus?>()) {
      return (data != null ? _i39bxglh.UploadStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id08z5nt.UserProfileResponse?>()) {
      return (data != null
              ? _id08z5nt.UserProfileResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ir0y0iu6.UserRole?>()) {
      return (data != null ? _ir0y0iu6.UserRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ig196cwg.WikimediaArticleSummary?>()) {
      return (data != null
              ? _ig196cwg.WikimediaArticleSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4gawl3v.WikimediaSearchHit?>()) {
      return (data != null ? _i4gawl3v.WikimediaSearchHit.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifleogx1.YugmoraUserProfile?>()) {
      return (data != null ? _ifleogx1.YugmoraUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == List<_ist7m0j5.ContributionEvidence>) {
      return (data as List)
              .map((e) => deserialize<_ist7m0j5.ContributionEvidence>(e))
              .toList()
          as T;
    }
    if (t == List<_ivzdqkik.MediaAsset>) {
      return (data as List)
              .map((e) => deserialize<_ivzdqkik.MediaAsset>(e))
              .toList()
          as T;
    }
    if (t == List<_ihbt09s3.ContributionTranscript>) {
      return (data as List)
              .map((e) => deserialize<_ihbt09s3.ContributionTranscript>(e))
              .toList()
          as T;
    }
    if (t == List<_i8kiw42q.Contribution>) {
      return (data as List)
              .map((e) => deserialize<_i8kiw42q.Contribution>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_isaqapjx.Place>) {
      return (data as List).map((e) => deserialize<_isaqapjx.Place>(e)).toList()
          as T;
    }
    if (t == List<_i1uldhjk.SavedStoryItem>) {
      return (data as List)
              .map((e) => deserialize<_i1uldhjk.SavedStoryItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iicv6qf0.StorySource>) {
      return (data as List)
              .map((e) => deserialize<_iicv6qf0.StorySource>(e))
              .toList()
          as T;
    }
    if (t == List<_ixuwv6na.Story>) {
      return (data as List).map((e) => deserialize<_ixuwv6na.Story>(e)).toList()
          as T;
    }
    if (t == List<_iiuiw5y4.AppRole>) {
      return (data as List)
              .map((e) => deserialize<_iiuiw5y4.AppRole>(e))
              .toList()
          as T;
    }
    if (t == List<_i2psgau6.ExternalGooglePlace>) {
      return (data as List)
              .map((e) => deserialize<_i2psgau6.ExternalGooglePlace>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_iu1euj78.WikimediaSearchHit>) {
      return (data as List)
              .map((e) => deserialize<_iu1euj78.WikimediaSearchHit>(e))
              .toList()
          as T;
    }
    if (t == List<_i2olv5gs.ModerationRecord>) {
      return (data as List)
              .map((e) => deserialize<_i2olv5gs.ModerationRecord>(e))
              .toList()
          as T;
    }
    if (t == List<_ir47k9u1.AppRole>) {
      return (data as List)
              .map((e) => deserialize<_ir47k9u1.AppRole>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iozummgq.ApiException => 'ApiException',
      _iiuiw5y4.AppRole => 'AppRole',
      _i8kiw42q.Contribution => 'Contribution',
      _is1gq3fi.ContributionDetail => 'ContributionDetail',
      _ist7m0j5.ContributionEvidence => 'ContributionEvidence',
      _ij2z7vil.ContributionPage => 'ContributionPage',
      _isk14qc9.ContributionStatus => 'ContributionStatus',
      _ihbt09s3.ContributionTranscript => 'ContributionTranscript',
      _ikmt34nj.CredibilityLabel => 'CredibilityLabel',
      _ih7exmaf.EvidenceSourceType => 'EvidenceSourceType',
      _im25aej4.ExternalGooglePlace => 'ExternalGooglePlace',
      _izw8z7ou.Greeting => 'Greeting',
      _ivzdqkik.MediaAsset => 'MediaAsset',
      _irb89da8.MediaType => 'MediaType',
      _iu821fma.MediaUploadTicket => 'MediaUploadTicket',
      _isprad2t.ModerationAction => 'ModerationAction',
      _i6cxm7hv.ModerationDecisionResult => 'ModerationDecisionResult',
      _ihchegt6.ModerationRecord => 'ModerationRecord',
      _isaqapjx.Place => 'Place',
      _iq2ie01q.PlaceExplanationResponse => 'PlaceExplanationResponse',
      _im2g8iby.PlacePage => 'PlacePage',
      _ikkb4c8s.SavedStory => 'SavedStory',
      _i1uldhjk.SavedStoryItem => 'SavedStoryItem',
      _iz5zk38j.SavedStoryPage => 'SavedStoryPage',
      _ixuwv6na.Story => 'Story',
      _igjb5au9.StoryCategory => 'StoryCategory',
      _iw4wvxhd.StoryDetail => 'StoryDetail',
      _io58o110.StoryNarrationResponse => 'StoryNarrationResponse',
      _iwi8z86p.StoryPage => 'StoryPage',
      _iicv6qf0.StorySource => 'StorySource',
      _it78hhs2.StorySummaryResponse => 'StorySummaryResponse',
      _icnrzz3t.StoryTranslationResponse => 'StoryTranslationResponse',
      _ify487nq.SttOutputMode => 'SttOutputMode',
      _iymakspx.TranscriptStatus => 'TranscriptStatus',
      _i39bxglh.UploadStatus => 'UploadStatus',
      _id08z5nt.UserProfileResponse => 'UserProfileResponse',
      _ir0y0iu6.UserRole => 'UserRole',
      _ig196cwg.WikimediaArticleSummary => 'WikimediaArticleSummary',
      _i4gawl3v.WikimediaSearchHit => 'WikimediaSearchHit',
      _ifleogx1.YugmoraUserProfile => 'YugmoraUserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('yugmora.', '');
    }

    switch (data) {
      case _iozummgq.ApiException():
        return 'ApiException';
      case _iiuiw5y4.AppRole():
        return 'AppRole';
      case _i8kiw42q.Contribution():
        return 'Contribution';
      case _is1gq3fi.ContributionDetail():
        return 'ContributionDetail';
      case _ist7m0j5.ContributionEvidence():
        return 'ContributionEvidence';
      case _ij2z7vil.ContributionPage():
        return 'ContributionPage';
      case _isk14qc9.ContributionStatus():
        return 'ContributionStatus';
      case _ihbt09s3.ContributionTranscript():
        return 'ContributionTranscript';
      case _ikmt34nj.CredibilityLabel():
        return 'CredibilityLabel';
      case _ih7exmaf.EvidenceSourceType():
        return 'EvidenceSourceType';
      case _im25aej4.ExternalGooglePlace():
        return 'ExternalGooglePlace';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ivzdqkik.MediaAsset():
        return 'MediaAsset';
      case _irb89da8.MediaType():
        return 'MediaType';
      case _iu821fma.MediaUploadTicket():
        return 'MediaUploadTicket';
      case _isprad2t.ModerationAction():
        return 'ModerationAction';
      case _i6cxm7hv.ModerationDecisionResult():
        return 'ModerationDecisionResult';
      case _ihchegt6.ModerationRecord():
        return 'ModerationRecord';
      case _isaqapjx.Place():
        return 'Place';
      case _iq2ie01q.PlaceExplanationResponse():
        return 'PlaceExplanationResponse';
      case _im2g8iby.PlacePage():
        return 'PlacePage';
      case _ikkb4c8s.SavedStory():
        return 'SavedStory';
      case _i1uldhjk.SavedStoryItem():
        return 'SavedStoryItem';
      case _iz5zk38j.SavedStoryPage():
        return 'SavedStoryPage';
      case _ixuwv6na.Story():
        return 'Story';
      case _igjb5au9.StoryCategory():
        return 'StoryCategory';
      case _iw4wvxhd.StoryDetail():
        return 'StoryDetail';
      case _io58o110.StoryNarrationResponse():
        return 'StoryNarrationResponse';
      case _iwi8z86p.StoryPage():
        return 'StoryPage';
      case _iicv6qf0.StorySource():
        return 'StorySource';
      case _it78hhs2.StorySummaryResponse():
        return 'StorySummaryResponse';
      case _icnrzz3t.StoryTranslationResponse():
        return 'StoryTranslationResponse';
      case _ify487nq.SttOutputMode():
        return 'SttOutputMode';
      case _iymakspx.TranscriptStatus():
        return 'TranscriptStatus';
      case _i39bxglh.UploadStatus():
        return 'UploadStatus';
      case _id08z5nt.UserProfileResponse():
        return 'UserProfileResponse';
      case _ir0y0iu6.UserRole():
        return 'UserRole';
      case _ig196cwg.WikimediaArticleSummary():
        return 'WikimediaArticleSummary';
      case _i4gawl3v.WikimediaSearchHit():
        return 'WikimediaSearchHit';
      case _ifleogx1.YugmoraUserProfile():
        return 'YugmoraUserProfile';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ApiException') {
      return deserialize<_iozummgq.ApiException>(data['data']);
    }
    if (dataClassName == 'AppRole') {
      return deserialize<_iiuiw5y4.AppRole>(data['data']);
    }
    if (dataClassName == 'Contribution') {
      return deserialize<_i8kiw42q.Contribution>(data['data']);
    }
    if (dataClassName == 'ContributionDetail') {
      return deserialize<_is1gq3fi.ContributionDetail>(data['data']);
    }
    if (dataClassName == 'ContributionEvidence') {
      return deserialize<_ist7m0j5.ContributionEvidence>(data['data']);
    }
    if (dataClassName == 'ContributionPage') {
      return deserialize<_ij2z7vil.ContributionPage>(data['data']);
    }
    if (dataClassName == 'ContributionStatus') {
      return deserialize<_isk14qc9.ContributionStatus>(data['data']);
    }
    if (dataClassName == 'ContributionTranscript') {
      return deserialize<_ihbt09s3.ContributionTranscript>(data['data']);
    }
    if (dataClassName == 'CredibilityLabel') {
      return deserialize<_ikmt34nj.CredibilityLabel>(data['data']);
    }
    if (dataClassName == 'EvidenceSourceType') {
      return deserialize<_ih7exmaf.EvidenceSourceType>(data['data']);
    }
    if (dataClassName == 'ExternalGooglePlace') {
      return deserialize<_im25aej4.ExternalGooglePlace>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'MediaAsset') {
      return deserialize<_ivzdqkik.MediaAsset>(data['data']);
    }
    if (dataClassName == 'MediaType') {
      return deserialize<_irb89da8.MediaType>(data['data']);
    }
    if (dataClassName == 'MediaUploadTicket') {
      return deserialize<_iu821fma.MediaUploadTicket>(data['data']);
    }
    if (dataClassName == 'ModerationAction') {
      return deserialize<_isprad2t.ModerationAction>(data['data']);
    }
    if (dataClassName == 'ModerationDecisionResult') {
      return deserialize<_i6cxm7hv.ModerationDecisionResult>(data['data']);
    }
    if (dataClassName == 'ModerationRecord') {
      return deserialize<_ihchegt6.ModerationRecord>(data['data']);
    }
    if (dataClassName == 'Place') {
      return deserialize<_isaqapjx.Place>(data['data']);
    }
    if (dataClassName == 'PlaceExplanationResponse') {
      return deserialize<_iq2ie01q.PlaceExplanationResponse>(data['data']);
    }
    if (dataClassName == 'PlacePage') {
      return deserialize<_im2g8iby.PlacePage>(data['data']);
    }
    if (dataClassName == 'SavedStory') {
      return deserialize<_ikkb4c8s.SavedStory>(data['data']);
    }
    if (dataClassName == 'SavedStoryItem') {
      return deserialize<_i1uldhjk.SavedStoryItem>(data['data']);
    }
    if (dataClassName == 'SavedStoryPage') {
      return deserialize<_iz5zk38j.SavedStoryPage>(data['data']);
    }
    if (dataClassName == 'Story') {
      return deserialize<_ixuwv6na.Story>(data['data']);
    }
    if (dataClassName == 'StoryCategory') {
      return deserialize<_igjb5au9.StoryCategory>(data['data']);
    }
    if (dataClassName == 'StoryDetail') {
      return deserialize<_iw4wvxhd.StoryDetail>(data['data']);
    }
    if (dataClassName == 'StoryNarrationResponse') {
      return deserialize<_io58o110.StoryNarrationResponse>(data['data']);
    }
    if (dataClassName == 'StoryPage') {
      return deserialize<_iwi8z86p.StoryPage>(data['data']);
    }
    if (dataClassName == 'StorySource') {
      return deserialize<_iicv6qf0.StorySource>(data['data']);
    }
    if (dataClassName == 'StorySummaryResponse') {
      return deserialize<_it78hhs2.StorySummaryResponse>(data['data']);
    }
    if (dataClassName == 'StoryTranslationResponse') {
      return deserialize<_icnrzz3t.StoryTranslationResponse>(data['data']);
    }
    if (dataClassName == 'SttOutputMode') {
      return deserialize<_ify487nq.SttOutputMode>(data['data']);
    }
    if (dataClassName == 'TranscriptStatus') {
      return deserialize<_iymakspx.TranscriptStatus>(data['data']);
    }
    if (dataClassName == 'UploadStatus') {
      return deserialize<_i39bxglh.UploadStatus>(data['data']);
    }
    if (dataClassName == 'UserProfileResponse') {
      return deserialize<_id08z5nt.UserProfileResponse>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_ir0y0iu6.UserRole>(data['data']);
    }
    if (dataClassName == 'WikimediaArticleSummary') {
      return deserialize<_ig196cwg.WikimediaArticleSummary>(data['data']);
    }
    if (dataClassName == 'WikimediaSearchHit') {
      return deserialize<_i4gawl3v.WikimediaSearchHit>(data['data']);
    }
    if (dataClassName == 'YugmoraUserProfile') {
      return deserialize<_ifleogx1.YugmoraUserProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('yugmora', this);
    _iacs.Protocol().registerHostProtocol('yugmora', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i8kiw42q.Contribution:
        return _i8kiw42q.Contribution.t;
      case _ist7m0j5.ContributionEvidence:
        return _ist7m0j5.ContributionEvidence.t;
      case _ihbt09s3.ContributionTranscript:
        return _ihbt09s3.ContributionTranscript.t;
      case _ivzdqkik.MediaAsset:
        return _ivzdqkik.MediaAsset.t;
      case _ihchegt6.ModerationRecord:
        return _ihchegt6.ModerationRecord.t;
      case _isaqapjx.Place:
        return _isaqapjx.Place.t;
      case _ikkb4c8s.SavedStory:
        return _ikkb4c8s.SavedStory.t;
      case _ixuwv6na.Story:
        return _ixuwv6na.Story.t;
      case _iicv6qf0.StorySource:
        return _iicv6qf0.StorySource.t;
      case _ir0y0iu6.UserRole:
        return _ir0y0iu6.UserRole.t;
      case _ifleogx1.YugmoraUserProfile:
        return _ifleogx1.YugmoraUserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'yugmora';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
