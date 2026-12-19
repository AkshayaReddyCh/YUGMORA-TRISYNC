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

/// Paginated response wrapper for a user's contributions.
abstract class ContributionPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContributionPage._({
    required this.items,
    required this.totalCount,
    required this.limit,
    required this.offset,
  });

  factory ContributionPage({
    required List<_i8kiw42q.Contribution> items,
    required int totalCount,
    required int limit,
    required int offset,
  }) = _ContributionPageImpl;

  factory ContributionPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ContributionPage(
      items: _ihm0ww75.Protocol().deserialize<List<_i8kiw42q.Contribution>>(
        jsonSerialization['items'],
      ),
      totalCount: jsonSerialization['totalCount'] as int,
      limit: jsonSerialization['limit'] as int,
      offset: jsonSerialization['offset'] as int,
    );
  }

  List<_i8kiw42q.Contribution> items;

  int totalCount;

  int limit;

  int offset;

  /// Returns a shallow copy of this [ContributionPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContributionPage copyWith({
    List<_i8kiw42q.Contribution>? items,
    int? totalCount,
    int? limit,
    int? offset,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContributionPage',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'totalCount': totalCount,
      'limit': limit,
      'offset': offset,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContributionPage',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'totalCount': totalCount,
      'limit': limit,
      'offset': offset,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ContributionPageImpl extends ContributionPage {
  _ContributionPageImpl({
    required List<_i8kiw42q.Contribution> items,
    required int totalCount,
    required int limit,
    required int offset,
  }) : super._(
         items: items,
         totalCount: totalCount,
         limit: limit,
         offset: offset,
       );

  /// Returns a shallow copy of this [ContributionPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContributionPage copyWith({
    List<_i8kiw42q.Contribution>? items,
    int? totalCount,
    int? limit,
    int? offset,
  }) {
    return ContributionPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      totalCount: totalCount ?? this.totalCount,
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
    );
  }
}
