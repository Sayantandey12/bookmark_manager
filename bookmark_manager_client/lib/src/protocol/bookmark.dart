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

abstract class Bookmark
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Bookmark._({
    this.id,
    required this.ownerId,
    required this.url,
    required this.title,
    required this.collection,
    required this.tagsCsv,
    required this.isFavourite,
    required this.isDead,
    this.lastStatusCode,
    this.lastCheckedAt,
    required this.createdAt,
  });

  factory Bookmark({
    int? id,
    required _isc.UuidValue ownerId,
    required String url,
    required String title,
    required String collection,
    required String tagsCsv,
    required bool isFavourite,
    required bool isDead,
    int? lastStatusCode,
    DateTime? lastCheckedAt,
    required DateTime createdAt,
  }) = _BookmarkImpl;

  factory Bookmark.fromJson(Map<String, dynamic> jsonSerialization) {
    return Bookmark(
      id: jsonSerialization['id'] as int?,
      ownerId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerId'],
      ),
      url: jsonSerialization['url'] as String,
      title: jsonSerialization['title'] as String,
      collection: jsonSerialization['collection'] as String,
      tagsCsv: jsonSerialization['tagsCsv'] as String,
      isFavourite: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isFavourite'],
      ),
      isDead: _isc.BoolJsonExtension.fromJson(jsonSerialization['isDead']),
      lastStatusCode: jsonSerialization['lastStatusCode'] as int?,
      lastCheckedAt: jsonSerialization['lastCheckedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastCheckedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue ownerId;

  String url;

  String title;

  String collection;

  String tagsCsv;

  bool isFavourite;

  bool isDead;

  int? lastStatusCode;

  DateTime? lastCheckedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [Bookmark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Bookmark copyWith({
    int? id,
    _isc.UuidValue? ownerId,
    String? url,
    String? title,
    String? collection,
    String? tagsCsv,
    bool? isFavourite,
    bool? isDead,
    int? lastStatusCode,
    DateTime? lastCheckedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Bookmark',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'url': url,
      'title': title,
      'collection': collection,
      'tagsCsv': tagsCsv,
      'isFavourite': isFavourite,
      'isDead': isDead,
      if (lastStatusCode != null) 'lastStatusCode': lastStatusCode,
      if (lastCheckedAt != null) 'lastCheckedAt': lastCheckedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Bookmark',
      if (id != null) 'id': id,
      'ownerId': ownerId.toJson(),
      'url': url,
      'title': title,
      'collection': collection,
      'tagsCsv': tagsCsv,
      'isFavourite': isFavourite,
      'isDead': isDead,
      if (lastStatusCode != null) 'lastStatusCode': lastStatusCode,
      if (lastCheckedAt != null) 'lastCheckedAt': lastCheckedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BookmarkImpl extends Bookmark {
  _BookmarkImpl({
    int? id,
    required _isc.UuidValue ownerId,
    required String url,
    required String title,
    required String collection,
    required String tagsCsv,
    required bool isFavourite,
    required bool isDead,
    int? lastStatusCode,
    DateTime? lastCheckedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         url: url,
         title: title,
         collection: collection,
         tagsCsv: tagsCsv,
         isFavourite: isFavourite,
         isDead: isDead,
         lastStatusCode: lastStatusCode,
         lastCheckedAt: lastCheckedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Bookmark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Bookmark copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? ownerId,
    String? url,
    String? title,
    String? collection,
    String? tagsCsv,
    bool? isFavourite,
    bool? isDead,
    Object? lastStatusCode = _Undefined,
    DateTime? lastCheckedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return Bookmark(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      url: url ?? this.url,
      title: title ?? this.title,
      collection: collection ?? this.collection,
      tagsCsv: tagsCsv ?? this.tagsCsv,
      isFavourite: isFavourite ?? this.isFavourite,
      isDead: isDead ?? this.isDead,
      lastStatusCode: lastStatusCode is int?
          ? lastStatusCode
          : this.lastStatusCode,
      lastCheckedAt: lastCheckedAt is _isc.UndefinedSentinel
          ? this.lastCheckedAt
          : lastCheckedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
