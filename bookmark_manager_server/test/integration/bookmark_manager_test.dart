import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given BookmarkEndpoint', (sessionBuilder, endpoints) {
    final userAId = UuidValue.fromString(
      '11111111-1111-4111-8111-111111111111',
    );
    final userBId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );

    final sessionA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userAId.toString(),
        <Scope>{},
      ),
    );
    final sessionB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        userBId.toString(),
        <Scope>{},
      ),
    );

    test('http/https only, 404 marked dead, owner-only bookmarks', () async {
      // Reject non-http/https schemes.
      await expectLater(
        endpoints.bookmark.saveBookmark(
          sessionA,
          url: 'javascript:alert(1)',
          title: 'Bad link',
          collection: 'General',
          tags: const [],
        ),
        throwsArgumentError,
      );

      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((req) async {
        req.response.statusCode = req.uri.path == '/missing' ? 404 : 200;
        await req.response.close();
      });

      try {
        final deadBookmark = await endpoints.bookmark.saveBookmark(
          sessionA,
          url: 'http://127.0.0.1:${server.port}/missing',
          title: 'Missing Page',
          collection: 'Docs',
          tags: const ['ref'],
        );

        final checked = await endpoints.bookmark.checkLinkNow(
          sessionA,
          deadBookmark.id!,
        );
        expect(checked.isDead, isTrue);
        expect(checked.lastStatusCode, 404);

        // User B cannot see or delete User A's bookmarks.
        expect(
          await endpoints.bookmark.listBookmarks(
            sessionB,
            query: null,
            favouritesOnly: false,
          ),
          isEmpty,
        );
        await expectLater(
          endpoints.bookmark.deleteBookmark(sessionB, deadBookmark.id!),
          throwsException,
        );
      } finally {
        await server.close(force: true);
      }
    });
  });
}
