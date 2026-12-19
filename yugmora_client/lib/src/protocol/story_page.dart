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
import 'story.dart' as _ixuwv6na;

/// Paginated response wrapper for stories belonging to a place.
abstract class StoryPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryPage._({
    required this.items,
    required this.totalCount,
    required this.limit,
    required this.offset,
  });

  factory StoryPage({
    required List<_ixuwv6na.Story> items,
    required int totalCount,
    required int limit,
    required int offset,
  }) = _StoryPageImpl;

  factory StoryPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryPage(
      items: _ihm0ww75.Protocol().deserialize<List<_ixuwv6na.Story>>(
        jsonSerialization['items'],
      ),
      totalCount: jsonSerialization['totalCount'] as int,
      limit: jsonSerialization['limit'] as int,
      offset: jsonSerialization['offset'] as int,
    );
  }

  List<_ixuwv6na.Story> items;

  int totalCount;

  int limit;

  int offset;

  /// Returns a shallow copy of this [StoryPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryPage copyWith({
    List<_ixuwv6na.Story>? items,
    int? totalCount,
    int? limit,
    int? offset,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryPage',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'totalCount': totalCount,
      'limit': limit,
      'offset': offset,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryPage',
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

class _StoryPageImpl extends StoryPage {
  _StoryPageImpl({
    required List<_ixuwv6na.Story> items,
    required int totalCount,
    required int limit,
    required int offset,
  }) : super._(
         items: items,
         totalCount: totalCount,
         limit: limit,
         offset: offset,
       );

  /// Returns a shallow copy of this [StoryPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryPage copyWith({
    List<_ixuwv6na.Story>? items,
    int? totalCount,
    int? limit,
    int? offset,
  }) {
    return StoryPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      totalCount: totalCount ?? this.totalCount,
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
    );
  }
}
