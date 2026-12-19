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

/// Moderation action recorded in the immutable audit trail.
enum ModerationAction implements _isc.SerializableModel {
  approve,
  reject,
  request_changes;

  static ModerationAction fromJson(String name) {
    switch (name) {
      case 'approve':
        return ModerationAction.approve;
      case 'reject':
        return ModerationAction.reject;
      case 'request_changes':
        return ModerationAction.request_changes;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ModerationAction"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
