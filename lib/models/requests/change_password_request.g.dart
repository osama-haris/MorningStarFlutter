// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<ChangePasswordRequest> _$changePasswordRequestSerializer =
    _$ChangePasswordRequestSerializer();

class _$ChangePasswordRequestSerializer
    implements StructuredSerializer<ChangePasswordRequest> {
  @override
  final Iterable<Type> types = const [
    ChangePasswordRequest,
    _$ChangePasswordRequest,
  ];
  @override
  final String wireName = 'ChangePasswordRequest';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    ChangePasswordRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[];
    Object? value;
    value = object.old_password;
    if (value != null) {
      result
        ..add('old_password')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.new_password;
    if (value != null) {
      result
        ..add('new_password')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  ChangePasswordRequest deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ChangePasswordRequestBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'old_password':
          result.old_password =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'new_password':
          result.new_password =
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

class _$ChangePasswordRequest extends ChangePasswordRequest {
  @override
  final String? old_password;
  @override
  final String? new_password;

  factory _$ChangePasswordRequest([
    void Function(ChangePasswordRequestBuilder)? updates,
  ]) => (ChangePasswordRequestBuilder()..update(updates))._build();

  _$ChangePasswordRequest._({this.old_password, this.new_password}) : super._();
  @override
  ChangePasswordRequest rebuild(
    void Function(ChangePasswordRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ChangePasswordRequestBuilder toBuilder() =>
      ChangePasswordRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ChangePasswordRequest &&
        old_password == other.old_password &&
        new_password == other.new_password;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, old_password.hashCode);
    _$hash = $jc(_$hash, new_password.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ChangePasswordRequest')
          ..add('old_password', old_password)
          ..add('new_password', new_password))
        .toString();
  }
}

class ChangePasswordRequestBuilder
    implements Builder<ChangePasswordRequest, ChangePasswordRequestBuilder> {
  _$ChangePasswordRequest? _$v;

  String? _old_password;
  String? get old_password => _$this._old_password;
  set old_password(String? old_password) => _$this._old_password = old_password;

  String? _new_password;
  String? get new_password => _$this._new_password;
  set new_password(String? new_password) => _$this._new_password = new_password;

  ChangePasswordRequestBuilder() {
    ChangePasswordRequest._initializeBuilder(this);
  }

  ChangePasswordRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _old_password = $v.old_password;
      _new_password = $v.new_password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ChangePasswordRequest other) {
    _$v = other as _$ChangePasswordRequest;
  }

  @override
  void update(void Function(ChangePasswordRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ChangePasswordRequest build() => _build();

  _$ChangePasswordRequest _build() {
    final _$result =
        _$v ??
        _$ChangePasswordRequest._(
          old_password: old_password,
          new_password: new_password,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
