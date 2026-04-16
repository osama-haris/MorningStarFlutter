// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<User> _$userSerializer = _$UserSerializer();

class _$UserSerializer implements StructuredSerializer<User> {
  @override
  final Iterable<Type> types = const [User, _$User];
  @override
  final String wireName = 'User';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    User object, {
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
    value = object.full_name;
    if (value != null) {
      result
        ..add('full_name')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.email;
    if (value != null) {
      result
        ..add('email')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.role_id;
    if (value != null) {
      result
        ..add('role_id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.picture;
    if (value != null) {
      result
        ..add('picture')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.account_type;
    if (value != null) {
      result
        ..add('account_type')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.customer_id;
    if (value != null) {
      result
        ..add('customer_id')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.phone;
    if (value != null) {
      result
        ..add('phone')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.fcm_token;
    if (value != null) {
      result
        ..add('fcm_token')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(BuiltList, const [
              const FullType(String),
            ]),
          ),
        );
    }
    value = object.is_notification;
    if (value != null) {
      result
        ..add('is_notification')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(bool)),
        );
    }
    value = object.is_active;
    if (value != null) {
      result
        ..add('is_active')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(bool)),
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
    value = object.userMeta;
    if (value != null) {
      result
        ..add('user_meta')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(BuiltList, const [
              const FullType(UserMeta),
            ]),
          ),
        );
    }
    return result;
  }

  @override
  User deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserBuilder();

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
        case 'full_name':
          result.full_name =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'email':
          result.email =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'role_id':
          result.role_id =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int?;
          break;
        case 'picture':
          result.picture =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'account_type':
          result.account_type =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'customer_id':
          result.customer_id =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'phone':
          result.phone =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'fcm_token':
          result.fcm_token.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(String),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
        case 'is_notification':
          result.is_notification =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool?;
          break;
        case 'is_active':
          result.is_active =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool?;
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
        case 'user_meta':
          result.userMeta.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(UserMeta),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$User extends User {
  @override
  final int? id;
  @override
  final String? full_name;
  @override
  final String? email;
  @override
  final int? role_id;
  @override
  final String? picture;
  @override
  final String? account_type;
  @override
  final String? customer_id;
  @override
  final String? phone;
  @override
  final BuiltList<String>? fcm_token;
  @override
  final bool? is_notification;
  @override
  final bool? is_active;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  @override
  final BuiltList<UserMeta>? userMeta;

  factory _$User([void Function(UserBuilder)? updates]) =>
      (UserBuilder()..update(updates))._build();

  _$User._({
    this.id,
    this.full_name,
    this.email,
    this.role_id,
    this.picture,
    this.account_type,
    this.customer_id,
    this.phone,
    this.fcm_token,
    this.is_notification,
    this.is_active,
    this.createdAt,
    this.updatedAt,
    this.userMeta,
  }) : super._();
  @override
  User rebuild(void Function(UserBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserBuilder toBuilder() => UserBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is User &&
        id == other.id &&
        full_name == other.full_name &&
        email == other.email &&
        role_id == other.role_id &&
        picture == other.picture &&
        account_type == other.account_type &&
        customer_id == other.customer_id &&
        phone == other.phone &&
        fcm_token == other.fcm_token &&
        is_notification == other.is_notification &&
        is_active == other.is_active &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        userMeta == other.userMeta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, full_name.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, role_id.hashCode);
    _$hash = $jc(_$hash, picture.hashCode);
    _$hash = $jc(_$hash, account_type.hashCode);
    _$hash = $jc(_$hash, customer_id.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, fcm_token.hashCode);
    _$hash = $jc(_$hash, is_notification.hashCode);
    _$hash = $jc(_$hash, is_active.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, userMeta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'User')
          ..add('id', id)
          ..add('full_name', full_name)
          ..add('email', email)
          ..add('role_id', role_id)
          ..add('picture', picture)
          ..add('account_type', account_type)
          ..add('customer_id', customer_id)
          ..add('phone', phone)
          ..add('fcm_token', fcm_token)
          ..add('is_notification', is_notification)
          ..add('is_active', is_active)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('userMeta', userMeta))
        .toString();
  }
}

class UserBuilder implements Builder<User, UserBuilder> {
  _$User? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _full_name;
  String? get full_name => _$this._full_name;
  set full_name(String? full_name) => _$this._full_name = full_name;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  int? _role_id;
  int? get role_id => _$this._role_id;
  set role_id(int? role_id) => _$this._role_id = role_id;

  String? _picture;
  String? get picture => _$this._picture;
  set picture(String? picture) => _$this._picture = picture;

  String? _account_type;
  String? get account_type => _$this._account_type;
  set account_type(String? account_type) => _$this._account_type = account_type;

  String? _customer_id;
  String? get customer_id => _$this._customer_id;
  set customer_id(String? customer_id) => _$this._customer_id = customer_id;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  ListBuilder<String>? _fcm_token;
  ListBuilder<String> get fcm_token =>
      _$this._fcm_token ??= ListBuilder<String>();
  set fcm_token(ListBuilder<String>? fcm_token) =>
      _$this._fcm_token = fcm_token;

  bool? _is_notification;
  bool? get is_notification => _$this._is_notification;
  set is_notification(bool? is_notification) =>
      _$this._is_notification = is_notification;

  bool? _is_active;
  bool? get is_active => _$this._is_active;
  set is_active(bool? is_active) => _$this._is_active = is_active;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  ListBuilder<UserMeta>? _userMeta;
  ListBuilder<UserMeta> get userMeta =>
      _$this._userMeta ??= ListBuilder<UserMeta>();
  set userMeta(ListBuilder<UserMeta>? userMeta) => _$this._userMeta = userMeta;

  UserBuilder();

  UserBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _full_name = $v.full_name;
      _email = $v.email;
      _role_id = $v.role_id;
      _picture = $v.picture;
      _account_type = $v.account_type;
      _customer_id = $v.customer_id;
      _phone = $v.phone;
      _fcm_token = $v.fcm_token?.toBuilder();
      _is_notification = $v.is_notification;
      _is_active = $v.is_active;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _userMeta = $v.userMeta?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(User other) {
    _$v = other as _$User;
  }

  @override
  void update(void Function(UserBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  User build() => _build();

  _$User _build() {
    _$User _$result;
    try {
      _$result =
          _$v ??
          _$User._(
            id: id,
            full_name: full_name,
            email: email,
            role_id: role_id,
            picture: picture,
            account_type: account_type,
            customer_id: customer_id,
            phone: phone,
            fcm_token: _fcm_token?.build(),
            is_notification: is_notification,
            is_active: is_active,
            createdAt: createdAt,
            updatedAt: updatedAt,
            userMeta: _userMeta?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fcm_token';
        _fcm_token?.build();

        _$failedField = 'userMeta';
        _userMeta?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'User', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
