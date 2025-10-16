// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_db.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class UserPassDB extends _UserPassDB
    with RealmEntity, RealmObjectBase, RealmObject {
  UserPassDB(
    String id,
    String username,
    String password,
    String type,
    String category,
    String createdAt,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'username', username);
    RealmObjectBase.set(this, 'password', password);
    RealmObjectBase.set(this, 'type', type);
    RealmObjectBase.set(this, 'category', category);
    RealmObjectBase.set(this, 'createdAt', createdAt);
  }

  UserPassDB._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get username =>
      RealmObjectBase.get<String>(this, 'username') as String;
  @override
  set username(String value) => RealmObjectBase.set(this, 'username', value);

  @override
  String get password =>
      RealmObjectBase.get<String>(this, 'password') as String;
  @override
  set password(String value) => RealmObjectBase.set(this, 'password', value);

  @override
  String get type => RealmObjectBase.get<String>(this, 'type') as String;
  @override
  set type(String value) => RealmObjectBase.set(this, 'type', value);

  @override
  String get category =>
      RealmObjectBase.get<String>(this, 'category') as String;
  @override
  set category(String value) => RealmObjectBase.set(this, 'category', value);

  @override
  String get createdAt =>
      RealmObjectBase.get<String>(this, 'createdAt') as String;
  @override
  set createdAt(String value) => RealmObjectBase.set(this, 'createdAt', value);

  @override
  Stream<RealmObjectChanges<UserPassDB>> get changes =>
      RealmObjectBase.getChanges<UserPassDB>(this);

  @override
  Stream<RealmObjectChanges<UserPassDB>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<UserPassDB>(this, keyPaths);

  @override
  UserPassDB freeze() => RealmObjectBase.freezeObject<UserPassDB>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'username': username.toEJson(),
      'password': password.toEJson(),
      'type': type.toEJson(),
      'category': category.toEJson(),
      'createdAt': createdAt.toEJson(),
    };
  }

  static EJsonValue _toEJson(UserPassDB value) => value.toEJson();
  static UserPassDB _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'username': EJsonValue username,
        'password': EJsonValue password,
        'type': EJsonValue type,
        'category': EJsonValue category,
        'createdAt': EJsonValue createdAt,
      } =>
        UserPassDB(
          fromEJson(id),
          fromEJson(username),
          fromEJson(password),
          fromEJson(type),
          fromEJson(category),
          fromEJson(createdAt),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(UserPassDB._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
      ObjectType.realmObject,
      UserPassDB,
      'UserPassDB',
      [
        SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
        SchemaProperty('username', RealmPropertyType.string),
        SchemaProperty('password', RealmPropertyType.string),
        SchemaProperty('type', RealmPropertyType.string),
        SchemaProperty('category', RealmPropertyType.string),
        SchemaProperty('createdAt', RealmPropertyType.string),
      ],
    );
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
