// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<VerifyOtp> _$verifyOtpSerializer = _$VerifyOtpSerializer();

class _$VerifyOtpSerializer implements StructuredSerializer<VerifyOtp> {
  @override
  final Iterable<Type> types = const [VerifyOtp, _$VerifyOtp];
  @override
  final String wireName = 'VerifyOtp';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    VerifyOtp object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[];
    Object? value;
    value = object.email;
    if (value != null) {
      result
        ..add('email')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.otp;
    if (value != null) {
      result
        ..add('otp')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.type;
    if (value != null) {
      result
        ..add('type')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  VerifyOtp deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VerifyOtpBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'email':
          result.email =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'otp':
          result.otp =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'type':
          result.type =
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

class _$VerifyOtp extends VerifyOtp {
  @override
  final String? email;
  @override
  final String? otp;
  @override
  final String? type;

  factory _$VerifyOtp([void Function(VerifyOtpBuilder)? updates]) =>
      (VerifyOtpBuilder()..update(updates))._build();

  _$VerifyOtp._({this.email, this.otp, this.type}) : super._();
  @override
  VerifyOtp rebuild(void Function(VerifyOtpBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  VerifyOtpBuilder toBuilder() => VerifyOtpBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is VerifyOtp &&
        email == other.email &&
        otp == other.otp &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, otp.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'VerifyOtp')
          ..add('email', email)
          ..add('otp', otp)
          ..add('type', type))
        .toString();
  }
}

class VerifyOtpBuilder implements Builder<VerifyOtp, VerifyOtpBuilder> {
  _$VerifyOtp? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _otp;
  String? get otp => _$this._otp;
  set otp(String? otp) => _$this._otp = otp;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  VerifyOtpBuilder() {
    VerifyOtp._initializeBuilder(this);
  }

  VerifyOtpBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _otp = $v.otp;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(VerifyOtp other) {
    _$v = other as _$VerifyOtp;
  }

  @override
  void update(void Function(VerifyOtpBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  VerifyOtp build() => _build();

  _$VerifyOtp _build() {
    final _$result = _$v ?? _$VerifyOtp._(email: email, otp: otp, type: type);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
