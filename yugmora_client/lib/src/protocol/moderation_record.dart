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
import 'contribution_status.dart' as _isk14qc9;
import 'credibility_label.dart' as _ikmt34nj;
import 'moderation_action.dart' as _isprad2t;

/// Immutable audit record for every moderation decision on a contribution.
abstract class ModerationRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ModerationRecord._({
    this.id,
    required this.contributionId,
    required this.moderatorUserId,
    required this.action,
    required this.previousStatus,
    required this.newStatus,
    this.assignedCredibilityLabel,
    this.publishedStoryId,
    this.reason,
    required this.createdAt,
  });

  factory ModerationRecord({
    int? id,
    required int contributionId,
    required _isc.UuidValue moderatorUserId,
    required _isprad2t.ModerationAction action,
    required _isk14qc9.ContributionStatus previousStatus,
    required _isk14qc9.ContributionStatus newStatus,
    _ikmt34nj.CredibilityLabel? assignedCredibilityLabel,
    int? publishedStoryId,
    String? reason,
    required DateTime createdAt,
  }) = _ModerationRecordImpl;

  factory ModerationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ModerationRecord(
      id: jsonSerialization['id'] as int?,
      contributionId: jsonSerialization['contributionId'] as int,
      moderatorUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['moderatorUserId'],
      ),
      action: _isprad2t.ModerationAction.fromJson(
        (jsonSerialization['action'] as String),
      ),
      previousStatus: _isk14qc9.ContributionStatus.fromJson(
        (jsonSerialization['previousStatus'] as String),
      ),
      newStatus: _isk14qc9.ContributionStatus.fromJson(
        (jsonSerialization['newStatus'] as String),
      ),
      assignedCredibilityLabel:
          jsonSerialization['assignedCredibilityLabel'] == null
          ? null
          : _ikmt34nj.CredibilityLabel.fromJson(
              (jsonSerialization['assignedCredibilityLabel'] as String),
            ),
      publishedStoryId: jsonSerialization['publishedStoryId'] as int?,
      reason: jsonSerialization['reason'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int contributionId;

  _isc.UuidValue moderatorUserId;

  _isprad2t.ModerationAction action;

  _isk14qc9.ContributionStatus previousStatus;

  _isk14qc9.ContributionStatus newStatus;

  _ikmt34nj.CredibilityLabel? assignedCredibilityLabel;

  int? publishedStoryId;

  String? reason;

  DateTime createdAt;

  /// Returns a shallow copy of this [ModerationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ModerationRecord copyWith({
    int? id,
    int? contributionId,
    _isc.UuidValue? moderatorUserId,
    _isprad2t.ModerationAction? action,
    _isk14qc9.ContributionStatus? previousStatus,
    _isk14qc9.ContributionStatus? newStatus,
    _ikmt34nj.CredibilityLabel? assignedCredibilityLabel,
    int? publishedStoryId,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ModerationRecord',
      if (id != null) 'id': id,
      'contributionId': contributionId,
      'moderatorUserId': moderatorUserId.toJson(),
      'action': action.toJson(),
      'previousStatus': previousStatus.toJson(),
      'newStatus': newStatus.toJson(),
      if (assignedCredibilityLabel != null)
        'assignedCredibilityLabel': assignedCredibilityLabel?.toJson(),
      if (publishedStoryId != null) 'publishedStoryId': publishedStoryId,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ModerationRecord',
      if (id != null) 'id': id,
      'contributionId': contributionId,
      'moderatorUserId': moderatorUserId.toJson(),
      'action': action.toJson(),
      'previousStatus': previousStatus.toJson(),
      'newStatus': newStatus.toJson(),
      if (assignedCredibilityLabel != null)
        'assignedCredibilityLabel': assignedCredibilityLabel?.toJson(),
      if (publishedStoryId != null) 'publishedStoryId': publishedStoryId,
      if (reason != null) 'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ModerationRecordImpl extends ModerationRecord {
  _ModerationRecordImpl({
    int? id,
    required int contributionId,
    required _isc.UuidValue moderatorUserId,
    required _isprad2t.ModerationAction action,
    required _isk14qc9.ContributionStatus previousStatus,
    required _isk14qc9.ContributionStatus newStatus,
    _ikmt34nj.CredibilityLabel? assignedCredibilityLabel,
    int? publishedStoryId,
    String? reason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         contributionId: contributionId,
         moderatorUserId: moderatorUserId,
         action: action,
         previousStatus: previousStatus,
         newStatus: newStatus,
         assignedCredibilityLabel: assignedCredibilityLabel,
         publishedStoryId: publishedStoryId,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ModerationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ModerationRecord copyWith({
    Object? id = _Undefined,
    int? contributionId,
    _isc.UuidValue? moderatorUserId,
    _isprad2t.ModerationAction? action,
    _isk14qc9.ContributionStatus? previousStatus,
    _isk14qc9.ContributionStatus? newStatus,
    Object? assignedCredibilityLabel = _Undefined,
    Object? publishedStoryId = _Undefined,
    Object? reason = _Undefined,
    DateTime? createdAt,
  }) {
    return ModerationRecord(
      id: id is int? ? id : this.id,
      contributionId: contributionId ?? this.contributionId,
      moderatorUserId: moderatorUserId ?? this.moderatorUserId,
      action: action ?? this.action,
      previousStatus: previousStatus ?? this.previousStatus,
      newStatus: newStatus ?? this.newStatus,
      assignedCredibilityLabel:
          assignedCredibilityLabel is _ikmt34nj.CredibilityLabel?
          ? assignedCredibilityLabel
          : this.assignedCredibilityLabel,
      publishedStoryId: publishedStoryId is int?
          ? publishedStoryId
          : this.publishedStoryId,
      reason: reason is String? ? reason : this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
