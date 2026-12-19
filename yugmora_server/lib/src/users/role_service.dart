import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Server-side helper for reading application roles directly from PostgreSQL.
///
/// Querying `user_roles` on demand ensures role grants and revocations take
/// effect immediately rather than waiting for JWT refresh.
Future<List<AppRole>> getRolesForUser(
  Session session,
  UuidValue userId,
) async {
  final rows = await UserRole.db.find(
    session,
    where: (t) => t.userId.equals(userId),
    orderBy: (t) => t.id,
  );
  return rows.map((row) => row.role).toList(growable: false);
}

/// Returns `true` when [userId] currently holds [role] in `user_roles`.
Future<bool> userHasRole(
  Session session,
  UuidValue userId,
  AppRole role,
) async {
  final row = await UserRole.db.findFirstRow(
    session,
    where: (t) => t.userId.equals(userId) & t.role.equals(role),
  );
  return row != null;
}
