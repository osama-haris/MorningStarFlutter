// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_meta.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<UserMeta> _$userMetaSerializer = _$UserMetaSerializer();

class _$UserMetaSerializer implements StructuredSerializer<UserMeta> {
  @override
  final Iterable<Type> types = const [UserMeta, _$UserMeta];
  @override
  final String wireName = 'UserMeta';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    UserMeta object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.user_id;
    if (value != null) {
      result
        ..add('user_id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.meta;
    if (value != null) {
      result
        ..add('meta')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(UserMetaData),
          ),
        );
    }
    value = object.createdAt;
    if (value != null) {
      result
        ..add('createdAt')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.updatedAt;
    if (value != null) {
      result
        ..add('updatedAt')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  UserMeta deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserMetaBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int?;
          break;
        case 'user_id':
          result.user_id =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int?;
          break;
        case 'meta':
          result.meta.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(UserMetaData),
                )!
                as UserMetaData,
          );
          break;
        case 'createdAt':
          result.createdAt =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'updatedAt':
          result.updatedAt =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$UserMeta extends UserMeta {
  @override
  final int? id;
  @override
  final int? user_id;
  @override
  final UserMetaData? meta;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;

  factory _$UserMeta([void Function(UserMetaBuilder)? updates]) =>
      (UserMetaBuilder()..update(updates))._build();

  _$UserMeta._({
    this.id,
    this.user_id,
    this.meta,
    this.createdAt,
    this.updatedAt,
  }) : super._();
  @override
  UserMeta rebuild(void Function(UserMetaBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserMetaBuilder toBuilder() => UserMetaBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserMeta &&
        id == other.id &&
        user_id == other.user_id &&
        meta == other.meta &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, user_id.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserMeta')
          ..add('id', id)
          ..add('user_id', user_id)
          ..add('meta', meta)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class UserMetaBuilder implements Builder<UserMeta, UserMetaBuilder> {
  _$UserMeta? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  int? _user_id;
  int? get user_id => _$this._user_id;
  set user_id(int? user_id) => _$this._user_id = user_id;

  UserMetaDataBuilder? _meta;
  UserMetaDataBuilder get meta => _$this._meta ??= UserMetaDataBuilder();
  set meta(UserMetaDataBuilder? meta) => _$this._meta = meta;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  UserMetaBuilder();

  UserMetaBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _user_id = $v.user_id;
      _meta = $v.meta?.toBuilder();
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserMeta other) {
    _$v = other as _$UserMeta;
  }

  @override
  void update(void Function(UserMetaBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserMeta build() => _build();

  _$UserMeta _build() {
    _$UserMeta _$result;
    try {
      _$result =
          _$v ??
          _$UserMeta._(
            id: id,
            user_id: user_id,
            meta: _meta?.build(),
            createdAt: createdAt,
            updatedAt: updatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'meta';
        _meta?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UserMeta',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
