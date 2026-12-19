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

/// Explicit epistemic/credibility label distinguishing facts from memories and legends.
enum CredibilityLabel implements _isc.SerializableModel {
  documented_history,
  community_corroborated,
  personal_memory,
  local_legend,
  pending_review,
  disputed;

  static CredibilityLabel fromJson(String name) {
    switch (name) {
      case 'documented_history':
        return CredibilityLabel.documented_history;
      case 'community_corroborated':
        return CredibilityLabel.community_corroborated;
      case 'personal_memory':
        return CredibilityLabel.personal_memory;
      case 'local_legend':
        return CredibilityLabel.local_legend;
      case 'pending_review':
        return CredibilityLabel.pending_review;
      case 'disputed':
        return CredibilityLabel.disputed;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "CredibilityLabel"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
