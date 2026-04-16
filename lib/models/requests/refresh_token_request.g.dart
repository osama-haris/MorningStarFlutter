// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_token_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<RefreshTokenRequest> _$refreshTokenRequestSerializer =
    _$RefreshTokenRequestSerializer();

class _$RefreshTokenRequestSerializer
    implements StructuredSerializer<RefreshTokenRequest> {
  @override
  final Iterable<Type> types = const [
    RefreshTokenRequest,
    _$RefreshTokenRequest,
  ];
  @override
  final String wireName = 'RefreshTokenRequest';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    RefreshTokenRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[];
    Object? value;
    value = object.fcm_token;
    if (value != null) {
      result
        ..add('fcm_token')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  RefreshTokenRequest deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RefreshTokenRequestBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'fcm_token':
          result.fcm_token =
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

class _$RefreshTokenRequest extends RefreshTokenRequest {
  @override
  final String? fcm_token;

  factory _$RefreshTokenRequest([
    void Function(RefreshTokenRequestBuilder)? updates,
  ]) => (RefreshTokenRequestBuilder()..update(updates))._build();

  _$RefreshTokenRequest._({this.fcm_token}) : super._();
  @override
  RefreshTokenRequest rebuild(
    void Function(RefreshTokenRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RefreshTokenRequestBuilder toBuilder() =>
      RefreshTokenRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefreshTokenRequest && fcm_token == other.fcm_token;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fcm_token.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefreshTokenRequest')
      ..add('fcm_token', fcm_token)).toString();
  }
}

class RefreshTokenRequestBuilder
    implements Builder<RefreshTokenRequest, RefreshTokenRequestBuilder> {
  _$RefreshTokenRequest? _$v;

  String? _fcm_token;
  String? get fcm_token => _$this._fcm_token;
  set fcm_token(String? fcm_token) => _$this._fcm_token = fcm_token;

  RefreshTokenRequestBuilder() {
    RefreshTokenRequest._initializeBuilder(this);
  }

  RefreshTokenRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fcm_token = $v.fcm_token;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefreshTokenRequest other) {
    _$v = other as _$RefreshTokenRequest;
  }

  @override
  void update(void Function(RefreshTokenRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefreshTokenRequest build() => _build();

  _$RefreshTokenRequest _build() {
    final _$result = _$v ?? _$RefreshTokenRequest._(fcm_token: fcm_token);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
