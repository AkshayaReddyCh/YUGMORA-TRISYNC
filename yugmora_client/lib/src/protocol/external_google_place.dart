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
import 'place.dart' as _isaqapjx;

/// External Google Places API (New) result paired with Jagathi association status.
abstract class ExternalGooglePlace
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExternalGooglePlace._({
    required this.googlePlaceId,
    required this.displayName,
    this.formattedAddress,
    required this.latitude,
    required this.longitude,
    this.primaryType,
    required this.types,
    this.websiteUri,
    required this.attributionText,
    required this.isAssociatedWithJagathi,
    this.linkedJagathiPlace,
  });

  factory ExternalGooglePlace({
    required String googlePlaceId,
    required String displayName,
    String? formattedAddress,
    required double latitude,
    required double longitude,
    String? primaryType,
    required List<String> types,
    String? websiteUri,
    required String attributionText,
    required bool isAssociatedWithJagathi,
    _isaqapjx.Place? linkedJagathiPlace,
  }) = _ExternalGooglePlaceImpl;

  factory ExternalGooglePlace.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExternalGooglePlace(
      googlePlaceId: jsonSerialization['googlePlaceId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      formattedAddress: jsonSerialization['formattedAddress'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      primaryType: jsonSerialization['primaryType'] as String?,
      types: _ihm0ww75.Protocol().deserialize<List<String>>(
        jsonSerialization['types'],
      ),
      websiteUri: jsonSerialization['websiteUri'] as String?,
      attributionText: jsonSerialization['attributionText'] as String,
      isAssociatedWithJagathi: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isAssociatedWithJagathi'],
      ),
      linkedJagathiPlace: jsonSerialization['linkedJagathiPlace'] == null
          ? null
          : _ihm0ww75.Protocol().deserialize<_isaqapjx.Place>(
              jsonSerialization['linkedJagathiPlace'],
            ),
    );
  }

  String googlePlaceId;

  String displayName;

  String? formattedAddress;

  double latitude;

  double longitude;

  String? primaryType;

  List<String> types;

  String? websiteUri;

  String attributionText;

  bool isAssociatedWithJagathi;

  _isaqapjx.Place? linkedJagathiPlace;

  /// Returns a shallow copy of this [ExternalGooglePlace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExternalGooglePlace copyWith({
    String? googlePlaceId,
    String? displayName,
    String? formattedAddress,
    double? latitude,
    double? longitude,
    String? primaryType,
    List<String>? types,
    String? websiteUri,
    String? attributionText,
    bool? isAssociatedWithJagathi,
    _isaqapjx.Place? linkedJagathiPlace =
        const _UndefinedExternalGooglePlace$linkedJagathiPlace(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExternalGooglePlace',
      'googlePlaceId': googlePlaceId,
      'displayName': displayName,
      if (formattedAddress != null) 'formattedAddress': formattedAddress,
      'latitude': latitude,
      'longitude': longitude,
      if (primaryType != null) 'primaryType': primaryType,
      'types': types.toJson(),
      if (websiteUri != null) 'websiteUri': websiteUri,
      'attributionText': attributionText,
      'isAssociatedWithJagathi': isAssociatedWithJagathi,
      if (linkedJagathiPlace != null)
        'linkedJagathiPlace': linkedJagathiPlace?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExternalGooglePlace',
      'googlePlaceId': googlePlaceId,
      'displayName': displayName,
      if (formattedAddress != null) 'formattedAddress': formattedAddress,
      'latitude': latitude,
      'longitude': longitude,
      if (primaryType != null) 'primaryType': primaryType,
      'types': types.toJson(),
      if (websiteUri != null) 'websiteUri': websiteUri,
      'attributionText': attributionText,
      'isAssociatedWithJagathi': isAssociatedWithJagathi,
      if (linkedJagathiPlace != null)
        'linkedJagathiPlace': linkedJagathiPlace?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExternalGooglePlace$linkedJagathiPlace
    extends _isc.UndefinedSentinel
    implements _isaqapjx.Place {
  const _UndefinedExternalGooglePlace$linkedJagathiPlace();
}

class _ExternalGooglePlaceImpl extends ExternalGooglePlace {
  _ExternalGooglePlaceImpl({
    required String googlePlaceId,
    required String displayName,
    String? formattedAddress,
    required double latitude,
    required double longitude,
    String? primaryType,
    required List<String> types,
    String? websiteUri,
    required String attributionText,
    required bool isAssociatedWithJagathi,
    _isaqapjx.Place? linkedJagathiPlace,
  }) : super._(
         googlePlaceId: googlePlaceId,
         displayName: displayName,
         formattedAddress: formattedAddress,
         latitude: latitude,
         longitude: longitude,
         primaryType: primaryType,
         types: types,
         websiteUri: websiteUri,
         attributionText: attributionText,
         isAssociatedWithJagathi: isAssociatedWithJagathi,
         linkedJagathiPlace: linkedJagathiPlace,
       );

  /// Returns a shallow copy of this [ExternalGooglePlace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExternalGooglePlace copyWith({
    String? googlePlaceId,
    String? displayName,
    Object? formattedAddress = _Undefined,
    double? latitude,
    double? longitude,
    Object? primaryType = _Undefined,
    List<String>? types,
    Object? websiteUri = _Undefined,
    String? attributionText,
    bool? isAssociatedWithJagathi,
    _isaqapjx.Place? linkedJagathiPlace =
        const _UndefinedExternalGooglePlace$linkedJagathiPlace(),
  }) {
    return ExternalGooglePlace(
      googlePlaceId: googlePlaceId ?? this.googlePlaceId,
      displayName: displayName ?? this.displayName,
      formattedAddress: formattedAddress is String?
          ? formattedAddress
          : this.formattedAddress,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      primaryType: primaryType is String? ? primaryType : this.primaryType,
      types: types ?? this.types.map((e0) => e0).toList(),
      websiteUri: websiteUri is String? ? websiteUri : this.websiteUri,
      attributionText: attributionText ?? this.attributionText,
      isAssociatedWithJagathi:
          isAssociatedWithJagathi ?? this.isAssociatedWithJagathi,
      linkedJagathiPlace: linkedJagathiPlace is _isc.UndefinedSentinel
          ? this.linkedJagathiPlace?.copyWith()
          : linkedJagathiPlace,
    );
  }
}
