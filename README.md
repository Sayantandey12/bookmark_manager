# bookmark_manager

A personal bookmark manager with collections, tags, search, favourites, and dead-link checking built with Flutter and Serverpod (free, local-only setup).

## Idea
Save `http`/`https` links with titles, collections, and tags on your own Serverpod server, run scheduled or on-demand HTTP status checks to flag 404/broken links, and search your private bookmark library.

## Features
- Email/password authentication (`serverpod_auth_idp_server` / `serverpod_auth_idp_flutter`)
- Strict `http://` / `https://` URL validation
- Collections and normalized tags (`Tag`)
- Scheduled `DeadLinkCheckCall` future call + on-demand `checkLinkNow`
- Search, favourites, and per-user `ownerId` isolation

## Screens
- **Login (`SignInScreen`)**: Email/password sign-in card.
- **Bookmarks (`BookmarkHomeScreen`)**: Save link form and bookmark list with dead-link status and Check button.

## Models
- `Bookmark` (`ownerId`, `url`, `title`, `collection`, `tagsCsv`, `isFavourite`, `isDead`, `lastStatusCode`, `lastCheckedAt`, `createdAt`)
- `Tag` (`ownerId`, `name`)

## Endpoints
- `BookmarkEndpoint`: `saveBookmark`, `checkLinkNow`, `listBookmarks`, `toggleFavourite`, `deleteBookmark`

## How to Run
```powershell
cd bookmark_manager
dart pub get
cd bookmark_manager_server
serverpod generate
serverpod create-migration
cd ..
serverpod start
```

## Verified vs UNVERIFIED
- **Verified:**
  - None locally (authored as clean Serverpod + Flutter source without installing `serverpod_cli` or Pub packages on the host PC).
- **UNVERIFIED:**
  - `serverpod generate`, `serverpod create-migration`, `dart test` in `bookmark_manager_server`, `flutter test` in `bookmark_manager_flutter`, and live `serverpod start`.

## Known Limits
- Out of scope for v1: browser extension sync and archived page snapshots.
