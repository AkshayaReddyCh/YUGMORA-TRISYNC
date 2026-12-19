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
import 'dart:typed_data' as _idt;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Synthesized audio narration returned for an approved, published story.
abstract class StoryNarrationResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryNarrationResponse._({
    required this.storyId,
    required this.languageCode,
    required this.voice,
    required this.mimeType,
    required this.audioBytes,
    required this.byteLength,
  });

  factory StoryNarrationResponse({
    required int storyId,
    required String languageCode,
    required String voice,
    required String mimeType,
    required _idt.ByteData audioBytes,
    required int byteLength,
  }) = _StoryNarrationResponseImpl;

  factory StoryNarrationResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StoryNarrationResponse(
      storyId: jsonSerialization['storyId'] as int,
      languageCode: jsonSerialization['languageCode'] as String,
      voice: jsonSerialization['voice'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      audioBytes: _isc.ByteDataJsonExtension.fromJson(
        jsonSerialization['audioBytes'],
      ),
      byteLength: jsonSerialization['byteLength'] as int,
    );
  }

  int storyId;

  String languageCode;

  String voice;

  String mimeType;

  _idt.ByteData audioBytes;

  int byteLength;

  /// Returns a shallow copy of this [StoryNarrationResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryNarrationResponse copyWith({
    int? storyId,
    String? languageCode,
    String? voice,
    String? mimeType,
    _idt.ByteData? audioBytes,
    int? byteLength,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryNarrationResponse',
      'storyId': storyId,
      'languageCode': languageCode,
      'voice': voice,
      'mimeType': mimeType,
      'audioBytes': audioBytes.toJson(),
      'byteLength': byteLength,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryNarrationResponse',
      'storyId': storyId,
      'languageCode': languageCode,
      'voice': voice,
      'mimeType': mimeType,
      'audioBytes': audioBytes.toJson(),
      'byteLength': byteLength,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StoryNarrationResponseImpl extends StoryNarrationResponse {
  _StoryNarrationResponseImpl({
    required int storyId,
    required String languageCode,
    required String voice,
    required String mimeType,
    required _idt.ByteData audioBytes,
    required int byteLength,
  }) : super._(
         storyId: storyId,
         languageCode: languageCode,
         voice: voice,
         mimeType: mimeType,
         audioBytes: audioBytes,
         byteLength: byteLength,
       );

  /// Returns a shallow copy of this [StoryNarrationResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryNarrationResponse copyWith({
    int? storyId,
    String? languageCode,
    String? voice,
    String? mimeType,
    _idt.ByteData? audioBytes,
    int? byteLength,
  }) {
    return StoryNarrationResponse(
      storyId: storyId ?? this.storyId,
      languageCode: languageCode ?? this.languageCode,
      voice: voice ?? this.voice,
      mimeType: mimeType ?? this.mimeType,
      audioBytes: audioBytes ?? this.audioBytes.clone(),
      byteLength: byteLength ?? this.byteLength,
    );
  }
}
