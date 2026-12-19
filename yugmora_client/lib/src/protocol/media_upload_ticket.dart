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
import 'media_asset.dart' as _ivzdqkik;

/// Signed upload ticket returned before direct upload to Serverpod Cloud Storage.
abstract class MediaUploadTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MediaUploadTicket._({
    required this.mediaAsset,
    required this.uploadDescription,
  });

  factory MediaUploadTicket({
    required _ivzdqkik.MediaAsset mediaAsset,
    required String uploadDescription,
  }) = _MediaUploadTicketImpl;

  factory MediaUploadTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return MediaUploadTicket(
      mediaAsset: _ihm0ww75.Protocol().deserialize<_ivzdqkik.MediaAsset>(
        jsonSerialization['mediaAsset'],
      ),
      uploadDescription: jsonSerialization['uploadDescription'] as String,
    );
  }

  _ivzdqkik.MediaAsset mediaAsset;

  String uploadDescription;

  /// Returns a shallow copy of this [MediaUploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MediaUploadTicket copyWith({
    _ivzdqkik.MediaAsset? mediaAsset,
    String? uploadDescription,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MediaUploadTicket',
      'mediaAsset': mediaAsset.toJson(),
      'uploadDescription': uploadDescription,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MediaUploadTicket',
      'mediaAsset': mediaAsset.toJsonForProtocol(),
      'uploadDescription': uploadDescription,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MediaUploadTicketImpl extends MediaUploadTicket {
  _MediaUploadTicketImpl({
    required _ivzdqkik.MediaAsset mediaAsset,
    required String uploadDescription,
  }) : super._(
         mediaAsset: mediaAsset,
         uploadDescription: uploadDescription,
       );

  /// Returns a shallow copy of this [MediaUploadTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MediaUploadTicket copyWith({
    _ivzdqkik.MediaAsset? mediaAsset,
    String? uploadDescription,
  }) {
    return MediaUploadTicket(
      mediaAsset: mediaAsset ?? this.mediaAsset.copyWith(),
      uploadDescription: uploadDescription ?? this.uploadDescription,
    );
  }
}
