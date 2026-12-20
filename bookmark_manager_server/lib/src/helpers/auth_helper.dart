import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

UuidValue requireAuthUserId(Session session) {
  final auth = session.authenticated;
  if (auth == null) {
    throw Exception('Authentication required.');
  }
  return auth.authUserId;
}
