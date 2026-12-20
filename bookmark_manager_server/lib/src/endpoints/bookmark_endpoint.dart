import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import '../helpers/auth_helper.dart';

class BookmarkEndpoint extends Endpoint {
  Future<Bookmark> saveBookmark(
    Session session, {
    required String url,
    required String title,
    String collection = 'General',
    List<String> tags = const [],
  }) async {
    final userId = requireAuthUserId(session);
    final uri = Uri.tryParse(url.trim());
    if (uri == null ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.host.isEmpty) {
      throw ArgumentError('Only valid http:// or https:// URLs are allowed.');
    }

    final cleanTags = tags
        .map((t) => t.trim().toLowerCase())
        .where((t) => t.isNotEmpty)
        .toSet()
        .toList();
    for (final tag in cleanTags) {
      final existing = await Tag.db.findFirstRow(
        session,
        where: (t) => t.ownerId.equals(userId) & t.name.equals(tag),
      );
      if (existing == null) {
        await Tag.db.insertRow(session, Tag(ownerId: userId, name: tag));
      }
    }

    final saved = await Bookmark.db.insertRow(
      session,
      Bookmark(
        ownerId: userId,
        url: uri.toString(),
        title: title.trim().isEmpty ? uri.host : title.trim(),
        collection: collection.trim().isEmpty ? 'General' : collection.trim(),
        tagsCsv: cleanTags.join(','),
        isFavourite: false,
        isDead: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await session.serverpod.futureCalls
        .callWithDelay(const Duration(seconds: 1))
        .deadLinkCheckCall
        .invoke(saved);

    return saved;
  }

  Future<Bookmark> checkLinkNow(Session session, int bookmarkId) async {
    final userId = requireAuthUserId(session);
    final b = await Bookmark.db.findById(session, bookmarkId);
    if (b == null || b.ownerId != userId) {
      throw Exception('Bookmark not found.');
    }

    final uri = Uri.parse(b.url);
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final req = await client.getUrl(uri);
      final res = await req.close();
      final code = res.statusCode;
      await res.drain<void>();
      return Bookmark.db.updateRow(
        session,
        b.copyWith(
          isDead: code == 404 || code >= 500,
          lastStatusCode: code,
          lastCheckedAt: DateTime.now().toUtc(),
        ),
      );
    } catch (_) {
      return Bookmark.db.updateRow(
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

  Future<List<Bookmark>> listBookmarks(
    Session session, {
    String? query,
    bool favouritesOnly = false,
  }) async {
    final userId = requireAuthUserId(session);
    final all = await Bookmark.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.isFavourite.desc(), t.createdAt.desc()],
    );
    final q = query?.trim().toLowerCase() ?? '';
    return all.where((b) {
      if (favouritesOnly && !b.isFavourite) return false;
      if (q.isNotEmpty &&
          !b.title.toLowerCase().contains(q) &&
          !b.url.toLowerCase().contains(q) &&
          !b.tagsCsv.toLowerCase().contains(q)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<Bookmark> toggleFavourite(Session session, int bookmarkId) async {
    final userId = requireAuthUserId(session);
    final b = await Bookmark.db.findById(session, bookmarkId);
    if (b == null || b.ownerId != userId) {
      throw Exception('Bookmark not found.');
    }
    return Bookmark.db.updateRow(
      session,
      b.copyWith(isFavourite: !b.isFavourite),
    );
  }

  Future<bool> deleteBookmark(Session session, int bookmarkId) async {
    final userId = requireAuthUserId(session);
    final b = await Bookmark.db.findById(session, bookmarkId);
    if (b == null || b.ownerId != userId) {
      throw Exception('Bookmark not found.');
    }
    await Bookmark.db.deleteRow(session, b);
    return true;
  }
}
