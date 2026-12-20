import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Checks a bookmark URL and marks 404/unreachable links as dead.
class DeadLinkCheckCall extends FutureCall<Bookmark> {
  @override
  Future<void> invoke(Session session, Bookmark? object) async {
    if (object?.id == null) return;
    final b = await Bookmark.db.findById(session, object!.id!);
    if (b == null) return;

    final uri = Uri.tryParse(b.url);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return;
    }

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final req = await client.openUrl('HEAD', uri);
      final res = await req.close();
      final code = res.statusCode;
      await res.drain<void>();
      await Bookmark.db.updateRow(
        session,
        b.copyWith(
          isDead: code == 404 || code >= 500,
          lastStatusCode: code,
          lastCheckedAt: DateTime.now().toUtc(),
        ),
      );
    } catch (_) {
      await Bookmark.db.updateRow(
        session,
        b.copyWith(
          isDead: true,
          lastStatusCode: 0,
          lastCheckedAt: DateTime.now().toUtc(),
        ),
      );
    } finally {
      client.close(force: true);
    }
  }
}
