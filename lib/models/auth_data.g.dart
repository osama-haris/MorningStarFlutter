// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<AuthData> _$authDataSerializer = _$AuthDataSerializer();

class _$AuthDataSerializer implements StructuredSerializer<AuthData> {
  @override
  final Iterable<Type> types = const [AuthData, _$AuthData];
  @override
  final String wireName = 'AuthData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    AuthData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[];
    Object? value;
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
    value = object.password;
    if (value != null) {
      result
        ..add('password')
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
    value = object.profile_complete;
    if (value != null) {
      result
        ..add('profile_complete')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(bool)),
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
    value = object.otp_code;
    if (value != null) {
      result
        ..add('otp_code')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.otp_expiry;
    if (value != null) {
      result
        ..add('otp_expiry')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.otp_verify;
    if (value != null) {
      result
        ..add('otp_verify')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(bool)),
        );
    }
    value = object.is_verified;
    if (value != null) {
      result
        ..add('is_verified')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(bool)),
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
    value = object.role_id;
    if (value != null) {
      result
        ..add('role_id')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.updatedAt;
    if (value != null) {
      result
        ..add('updatedAt')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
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
    value = object.picture;
    if (value != null) {
      result
        ..add('picture')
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
    value = object.gender;
    if (value != null) {
      result
        ..add('gender')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.deleted_at;
    if (value != null) {
      result
        ..add('deleted_at')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.created_at;
    if (value != null) {
      result
        ..add('created_at')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.updated_at;
    if (value != null) {
      result
        ..add('updated_at')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  AuthData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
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
        case 'password':
          result.password =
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
        case 'profile_complete':
          result.profile_complete =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool?;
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
        case 'otp_code':
          result.otp_code =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'otp_expiry':
          result.otp_expiry =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'otp_verify':
          result.otp_verify =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool?;
          break;
        case 'is_verified':
          result.is_verified =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool?;
          break;
        case 'account_type':
          result.account_type =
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
        case 'updatedAt':
          result.updatedAt =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'createdAt':
          result.createdAt =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'picture':
          result.picture =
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
        case 'gender':
          result.gender =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'deleted_at':
          result.deleted_at =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'created_at':
          result.created_at =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'updated_at':
          result.updated_at =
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

class _$AuthData extends AuthData {
  @override
  final bool? is_notification;
  @override
  final bool? is_active;
  @override
  final int? id;
  @override
  final String? full_name;
  @override
  final String? email;
  @override
  final String? password;
  @override
  final String? phone;
  @override
  final bool? profile_complete;
  @override
  final BuiltList<String>? fcm_token;
  @override
  final String? otp_code;
  @override
  final String? otp_expiry;
  @override
  final bool? otp_verify;
  @override
  final bool? is_verified;
  @override
  final String? account_type;
  @override
  final int? role_id;
  @override
  final String? updatedAt;
  @override
  final String? createdAt;
  @override
  final String? picture;
  @override
  final String? customer_id;
  @override
  final String? gender;
  @override
  final String? deleted_at;
  @override
  final String? created_at;
  @override
  final String? updated_at;

  factory _$AuthData([void Function(AuthDataBuilder)? updates]) =>
      (AuthDataBuilder()..update(updates))._build();

  _$AuthData._({
    this.is_notification,
    this.is_active,
    this.id,
    this.full_name,
    this.email,
    this.password,
    this.phone,
    this.profile_complete,
    this.fcm_token,
    this.otp_code,
    this.otp_expiry,
    this.otp_verify,
    this.is_verified,
    this.account_type,
    this.role_id,
    this.updatedAt,
    this.createdAt,
    this.picture,
    this.customer_id,
    this.gender,
    this.deleted_at,
    this.created_at,
    this.updated_at,
  }) : super._();
  @override
  AuthData rebuild(void Function(AuthDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthDataBuilder toBuilder() => AuthDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthData &&
        is_notification == other.is_notification &&
        is_active == other.is_active &&
        id == other.id &&
        full_name == other.full_name &&
        email == other.email &&
        password == other.password &&
        phone == other.phone &&
        profile_complete == other.profile_complete &&
        fcm_token == other.fcm_token &&
        otp_code == other.otp_code &&
        otp_expiry == other.otp_expiry &&
        otp_verify == other.otp_verify &&
        is_verified == other.is_verified &&
        account_type == other.account_type &&
        role_id == other.role_id &&
        updatedAt == other.updatedAt &&
        createdAt == other.createdAt &&
        picture == other.picture &&
        customer_id == other.customer_id &&
        gender == other.gender &&
        deleted_at == other.deleted_at &&
        created_at == other.created_at &&
        updated_at == other.updated_at;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, is_notification.hashCode);
    _$hash = $jc(_$hash, is_active.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, full_name.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, phone.hashCode);
    _$hash = $jc(_$hash, profile_complete.hashCode);
    _$hash = $jc(_$hash, fcm_token.hashCode);
    _$hash = $jc(_$hash, otp_code.hashCode);
    _$hash = $jc(_$hash, otp_expiry.hashCode);
    _$hash = $jc(_$hash, otp_verify.hashCode);
    _$hash = $jc(_$hash, is_verified.hashCode);
    _$hash = $jc(_$hash, account_type.hashCode);
    _$hash = $jc(_$hash, role_id.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, picture.hashCode);
    _$hash = $jc(_$hash, customer_id.hashCode);
    _$hash = $jc(_$hash, gender.hashCode);
    _$hash = $jc(_$hash, deleted_at.hashCode);
    _$hash = $jc(_$hash, created_at.hashCode);
    _$hash = $jc(_$hash, updated_at.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthData')
          ..add('is_notification', is_notification)
          ..add('is_active', is_active)
          ..add('id', id)
          ..add('full_name', full_name)
          ..add('email', email)
          ..add('password', password)
          ..add('phone', phone)
          ..add('profile_complete', profile_complete)
          ..add('fcm_token', fcm_token)
          ..add('otp_code', otp_code)
          ..add('otp_expiry', otp_expiry)
          ..add('otp_verify', otp_verify)
          ..add('is_verified', is_verified)
          ..add('account_type', account_type)
          ..add('role_id', role_id)
          ..add('updatedAt', updatedAt)
          ..add('createdAt', createdAt)
          ..add('picture', picture)
          ..add('customer_id', customer_id)
          ..add('gender', gender)
          ..add('deleted_at', deleted_at)
          ..add('created_at', created_at)
          ..add('updated_at', updated_at))
        .toString();
  }
}

class AuthDataBuilder implements Builder<AuthData, AuthDataBuilder> {
  _$AuthData? _$v;

  bool? _is_notification;
  bool? get is_notification => _$this._is_notification;
  set is_notification(bool? is_notification) =>
      _$this._is_notification = is_notification;

  bool? _is_active;
  bool? get is_active => _$this._is_active;
  set is_active(bool? is_active) => _$this._is_active = is_active;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _full_name;
  String? get full_name => _$this._full_name;
  set full_name(String? full_name) => _$this._full_name = full_name;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  bool? _profile_complete;
  bool? get profile_complete => _$this._profile_complete;
  set profile_complete(bool? profile_complete) =>
      _$this._profile_complete = profile_complete;

  ListBuilder<String>? _fcm_token;
  ListBuilder<String> get fcm_token =>
      _$this._fcm_token ??= ListBuilder<String>();
  set fcm_token(ListBuilder<String>? fcm_token) =>
      _$this._fcm_token = fcm_token;

  String? _otp_code;
  String? get otp_code => _$this._otp_code;
  set otp_code(String? otp_code) => _$this._otp_code = otp_code;

  String? _otp_expiry;
  String? get otp_expiry => _$this._otp_expiry;
  set otp_expiry(String? otp_expiry) => _$this._otp_expiry = otp_expiry;

  bool? _otp_verify;
  bool? get otp_verify => _$this._otp_verify;
  set otp_verify(bool? otp_verify) => _$this._otp_verify = otp_verify;

  bool? _is_verified;
  bool? get is_verified => _$this._is_verified;
  set is_verified(bool? is_verified) => _$this._is_verified = is_verified;

  String? _account_type;
  String? get account_type => _$this._account_type;
  set account_type(String? account_type) => _$this._account_type = account_type;

  int? _role_id;
  int? get role_id => _$this._role_id;
  set role_id(int? role_id) => _$this._role_id = role_id;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _picture;
  String? get picture => _$this._picture;
  set picture(String? picture) => _$this._picture = picture;

  String? _customer_id;
  String? get customer_id => _$this._customer_id;
  set customer_id(String? customer_id) => _$this._customer_id = customer_id;

  String? _gender;
  String? get gender => _$this._gender;
  set gender(String? gender) => _$this._gender = gender;

  String? _deleted_at;
  String? get deleted_at => _$this._deleted_at;
  set deleted_at(String? deleted_at) => _$this._deleted_at = deleted_at;

  String? _created_at;
  String? get created_at => _$this._created_at;
  set created_at(String? created_at) => _$this._created_at = created_at;

  String? _updated_at;
  String? get updated_at => _$this._updated_at;
  set updated_at(String? updated_at) => _$this._updated_at = updated_at;

  AuthDataBuilder() {
    AuthData._initializeBuilder(this);
  }

  AuthDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _is_notification = $v.is_notification;
      _is_active = $v.is_active;
      _id = $v.id;
      _full_name = $v.full_name;
      _email = $v.email;
      _password = $v.password;
      _phone = $v.phone;
      _profile_complete = $v.profile_complete;
      _fcm_token = $v.fcm_token?.toBuilder();
      _otp_code = $v.otp_code;
      _otp_expiry = $v.otp_expiry;
      _otp_verify = $v.otp_verify;
      _is_verified = $v.is_verified;
      _account_type = $v.account_type;
      _role_id = $v.role_id;
      _updatedAt = $v.updatedAt;
      _createdAt = $v.createdAt;
      _picture = $v.picture;
      _customer_id = $v.customer_id;
      _gender = $v.gender;
      _deleted_at = $v.deleted_at;
      _created_at = $v.created_at;
      _updated_at = $v.updated_at;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthData other) {
    _$v = other as _$AuthData;
  }

  @override
  void update(void Function(AuthDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthData build() => _build();

  _$AuthData _build() {
    _$AuthData _$result;
    try {
      _$result =
          _$v ??
          _$AuthData._(
            is_notification: is_notification,
            is_active: is_active,
            id: id,
            full_name: full_name,
            email: email,
            password: password,
            phone: phone,
            profile_complete: profile_complete,
            fcm_token: _fcm_token?.build(),
            otp_code: otp_code,
            otp_expiry: otp_expiry,
            otp_verify: otp_verify,
            is_verified: is_verified,
            account_type: account_type,
            role_id: role_id,
            updatedAt: updatedAt,
            createdAt: createdAt,
            picture: picture,
            customer_id: customer_id,
            gender: gender,
            deleted_at: deleted_at,
            created_at: created_at,
            updated_at: updated_at,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fcm_token';
        _fcm_token?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AuthData',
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
