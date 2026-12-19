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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yugmora_client/src/protocol/protocol.dart' as _ihm0ww75;
import 'contribution.dart' as _i8kiw42q;
import 'contribution_evidence.dart' as _ist7m0j5;
import 'contribution_transcript.dart' as _ihbt09s3;
import 'media_asset.dart' as _ivzdqkik;

/// Full detail view of a contribution with linked evidence, media, and transcripts.
abstract class ContributionDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContributionDetail._({
    required this.contribution,
    required this.evidence,
    required this.media,
    required this.transcripts,
  });

  factory ContributionDetail({
    required _i8kiw42q.Contribution contribution,
    required List<_ist7m0j5.ContributionEvidence> evidence,
    required List<_ivzdqkik.MediaAsset> media,
    required List<_ihbt09s3.ContributionTranscript> transcripts,
  }) = _ContributionDetailImpl;

  factory ContributionDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContributionDetail(
      contribution: _ihm0ww75.Protocol().deserialize<_i8kiw42q.Contribution>(
        jsonSerialization['contribution'],
      ),
      evidence: _ihm0ww75.Protocol()
          .deserialize<List<_ist7m0j5.ContributionEvidence>>(
            jsonSerialization['evidence'],
          ),
      media: _ihm0ww75.Protocol().deserialize<List<_ivzdqkik.MediaAsset>>(
        jsonSerialization['media'],
      ),
      transcripts: _ihm0ww75.Protocol()
          .deserialize<List<_ihbt09s3.ContributionTranscript>>(
            jsonSerialization['transcripts'],
          ),
    );
  }

  _i8kiw42q.Contribution contribution;

  List<_ist7m0j5.ContributionEvidence> evidence;

  List<_ivzdqkik.MediaAsset> media;

  List<_ihbt09s3.ContributionTranscript> transcripts;

  /// Returns a shallow copy of this [ContributionDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContributionDetail copyWith({
    _i8kiw42q.Contribution? contribution,
    List<_ist7m0j5.ContributionEvidence>? evidence,
    List<_ivzdqkik.MediaAsset>? media,
    List<_ihbt09s3.ContributionTranscript>? transcripts,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContributionDetail',
      'contribution': contribution.toJson(),
      'evidence': evidence.toJson(valueToJson: (v) => v.toJson()),
      'media': media.toJson(valueToJson: (v) => v.toJson()),
      'transcripts': transcripts.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContributionDetail',
      'contribution': contribution.toJsonForProtocol(),
      'evidence': evidence.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'media': media.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'transcripts': transcripts.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ContributionDetailImpl extends ContributionDetail {
  _ContributionDetailImpl({
    required _i8kiw42q.Contribution contribution,
    required List<_ist7m0j5.ContributionEvidence> evidence,
    required List<_ivzdqkik.MediaAsset> media,
    required List<_ihbt09s3.ContributionTranscript> transcripts,
  }) : super._(
         contribution: contribution,
         evidence: evidence,
         media: media,
         transcripts: transcripts,
       );

  /// Returns a shallow copy of this [ContributionDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContributionDetail copyWith({
    _i8kiw42q.Contribution? contribution,
    List<_ist7m0j5.ContributionEvidence>? evidence,
    List<_ivzdqkik.MediaAsset>? media,
    List<_ihbt09s3.ContributionTranscript>? transcripts,
  }) {
    return ContributionDetail(
      contribution: contribution ?? this.contribution.copyWith(),
      evidence: evidence ?? this.evidence.map((e0) => e0.copyWith()).toList(),
      media: media ?? this.media.map((e0) => e0.copyWith()).toList(),
      transcripts:
          transcripts ?? this.transcripts.map((e0) => e0.copyWith()).toList(),
    );
  }
}
