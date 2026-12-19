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

/// AI-assisted, source-grounded explanation of a Jagathi Place.
abstract class PlaceExplanationResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlaceExplanationResponse._({
    required this.placeId,
    required this.languageCode,
    required this.explanation,
    required this.usedStoryIds,
    required this.usedWikimediaTitles,
    required this.model,
    required this.isAiAssisted,
  });

  factory PlaceExplanationResponse({
    required int placeId,
    required String languageCode,
    required String explanation,
    required List<int> usedStoryIds,
    required List<String> usedWikimediaTitles,
    required String model,
    required bool isAiAssisted,
  }) = _PlaceExplanationResponseImpl;

  factory PlaceExplanationResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PlaceExplanationResponse(
      placeId: jsonSerialization['placeId'] as int,
      languageCode: jsonSerialization['languageCode'] as String,
      explanation: jsonSerialization['explanation'] as String,
      usedStoryIds: _ihm0ww75.Protocol().deserialize<List<int>>(
        jsonSerialization['usedStoryIds'],
      ),
      usedWikimediaTitles: _ihm0ww75.Protocol().deserialize<List<String>>(
        jsonSerialization['usedWikimediaTitles'],
      ),
      model: jsonSerialization['model'] as String,
      isAiAssisted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isAiAssisted'],
      ),
    );
  }

  int placeId;

  String languageCode;

  String explanation;

  List<int> usedStoryIds;

  List<String> usedWikimediaTitles;

  String model;

  bool isAiAssisted;

  /// Returns a shallow copy of this [PlaceExplanationResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlaceExplanationResponse copyWith({
    int? placeId,
    String? languageCode,
    String? explanation,
    List<int>? usedStoryIds,
    List<String>? usedWikimediaTitles,
    String? model,
    bool? isAiAssisted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaceExplanationResponse',
      'placeId': placeId,
      'languageCode': languageCode,
      'explanation': explanation,
      'usedStoryIds': usedStoryIds.toJson(),
      'usedWikimediaTitles': usedWikimediaTitles.toJson(),
      'model': model,
      'isAiAssisted': isAiAssisted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaceExplanationResponse',
      'placeId': placeId,
      'languageCode': languageCode,
      'explanation': explanation,
      'usedStoryIds': usedStoryIds.toJson(),
      'usedWikimediaTitles': usedWikimediaTitles.toJson(),
      'model': model,
      'isAiAssisted': isAiAssisted,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlaceExplanationResponseImpl extends PlaceExplanationResponse {
  _PlaceExplanationResponseImpl({
    required int placeId,
    required String languageCode,
    required String explanation,
    required List<int> usedStoryIds,
    required List<String> usedWikimediaTitles,
    required String model,
    required bool isAiAssisted,
  }) : super._(
         placeId: placeId,
         languageCode: languageCode,
         explanation: explanation,
         usedStoryIds: usedStoryIds,
         usedWikimediaTitles: usedWikimediaTitles,
         model: model,
         isAiAssisted: isAiAssisted,
       );

  /// Returns a shallow copy of this [PlaceExplanationResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlaceExplanationResponse copyWith({
    int? placeId,
    String? languageCode,
    String? explanation,
    List<int>? usedStoryIds,
    List<String>? usedWikimediaTitles,
    String? model,
    bool? isAiAssisted,
  }) {
    return PlaceExplanationResponse(
      placeId: placeId ?? this.placeId,
      languageCode: languageCode ?? this.languageCode,
      explanation: explanation ?? this.explanation,
      usedStoryIds: usedStoryIds ?? this.usedStoryIds.map((e0) => e0).toList(),
      usedWikimediaTitles:
          usedWikimediaTitles ??
          this.usedWikimediaTitles.map((e0) => e0).toList(),
      model: model ?? this.model,
      isAiAssisted: isAiAssisted ?? this.isAiAssisted,
    );
  }
}
