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
import 'moderation_record.dart' as _ihchegt6;
import 'story.dart' as _ixuwv6na;

/// Result returned after executing a moderation decision.
abstract class ModerationDecisionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationDecisionResult._({
    required this.contribution,
    required this.moderationRecord,
    this.publishedStory,
  });

  factory ModerationDecisionResult({
    required _i8kiw42q.Contribution contribution,
    required _ihchegt6.ModerationRecord moderationRecord,
    _ixuwv6na.Story? publishedStory,
  }) = _ModerationDecisionResultImpl;

  factory ModerationDecisionResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ModerationDecisionResult(
      contribution: _ihm0ww75.Protocol().deserialize<_i8kiw42q.Contribution>(
        jsonSerialization['contribution'],
      ),
      moderationRecord: _ihm0ww75.Protocol()
          .deserialize<_ihchegt6.ModerationRecord>(
            jsonSerialization['moderationRecord'],
          ),
      publishedStory: jsonSerialization['publishedStory'] == null
          ? null
          : _ihm0ww75.Protocol().deserialize<_ixuwv6na.Story>(
              jsonSerialization['publishedStory'],
            ),
    );
  }

  _i8kiw42q.Contribution contribution;

  _ihchegt6.ModerationRecord moderationRecord;

  _ixuwv6na.Story? publishedStory;

  /// Returns a shallow copy of this [ModerationDecisionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationDecisionResult copyWith({
    _i8kiw42q.Contribution? contribution,
    _ihchegt6.ModerationRecord? moderationRecord,
    _ixuwv6na.Story? publishedStory =
        const _UndefinedModerationDecisionResult$publishedStory(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationDecisionResult',
      'contribution': contribution.toJson(),
      'moderationRecord': moderationRecord.toJson(),
      if (publishedStory != null) 'publishedStory': publishedStory?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationDecisionResult',
      'contribution': contribution.toJsonForProtocol(),
      'moderationRecord': moderationRecord.toJsonForProtocol(),
      if (publishedStory != null)
        'publishedStory': publishedStory?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedModerationDecisionResult$publishedStory
    extends _isc.UndefinedSentinel
    implements _ixuwv6na.Story {
  const _UndefinedModerationDecisionResult$publishedStory();
}

class _ModerationDecisionResultImpl extends ModerationDecisionResult {
  _ModerationDecisionResultImpl({
    required _i8kiw42q.Contribution contribution,
    required _ihchegt6.ModerationRecord moderationRecord,
    _ixuwv6na.Story? publishedStory,
  }) : super._(
         contribution: contribution,
         moderationRecord: moderationRecord,
         publishedStory: publishedStory,
       );

  /// Returns a shallow copy of this [ModerationDecisionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationDecisionResult copyWith({
    _i8kiw42q.Contribution? contribution,
    _ihchegt6.ModerationRecord? moderationRecord,
    _ixuwv6na.Story? publishedStory =
        const _UndefinedModerationDecisionResult$publishedStory(),
  }) {
    return ModerationDecisionResult(
      contribution: contribution ?? this.contribution.copyWith(),
      moderationRecord: moderationRecord ?? this.moderationRecord.copyWith(),
      publishedStory: publishedStory is _isc.UndefinedSentinel
          ? this.publishedStory?.copyWith()
          : publishedStory,
    );
  }
}
