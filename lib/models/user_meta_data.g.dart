// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_meta_data.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<UserMetaData> _$userMetaDataSerializer = _$UserMetaDataSerializer();

class _$UserMetaDataSerializer implements StructuredSerializer<UserMetaData> {
  @override
  final Iterable<Type> types = const [UserMetaData, _$UserMetaData];
  @override
  final String wireName = 'UserMetaData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    UserMetaData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[];
    Object? value;
    value = object.license_id;
    if (value != null) {
      result
        ..add('license_id')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.certificates;
    if (value != null) {
      result
        ..add('certificates')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(BuiltList, const [
              const FullType(String),
            ]),
          ),
        );
    }
    return result;
  }

  @override
  UserMetaData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserMetaDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'license_id':
          result.license_id =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'certificates':
          result.certificates.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(String),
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

class _$UserMetaData extends UserMetaData {
  @override
  final String? license_id;
  @override
  final BuiltList<String>? certificates;

  factory _$UserMetaData([void Function(UserMetaDataBuilder)? updates]) =>
      (UserMetaDataBuilder()..update(updates))._build();

  _$UserMetaData._({this.license_id, this.certificates}) : super._();
  @override
  UserMetaData rebuild(void Function(UserMetaDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserMetaDataBuilder toBuilder() => UserMetaDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserMetaData &&
        license_id == other.license_id &&
        certificates == other.certificates;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, license_id.hashCode);
    _$hash = $jc(_$hash, certificates.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserMetaData')
          ..add('license_id', license_id)
          ..add('certificates', certificates))
        .toString();
  }
}

class UserMetaDataBuilder
    implements Builder<UserMetaData, UserMetaDataBuilder> {
  _$UserMetaData? _$v;

  String? _license_id;
  String? get license_id => _$this._license_id;
  set license_id(String? license_id) => _$this._license_id = license_id;

  ListBuilder<String>? _certificates;
  ListBuilder<String> get certificates =>
      _$this._certificates ??= ListBuilder<String>();
  set certificates(ListBuilder<String>? certificates) =>
      _$this._certificates = certificates;

  UserMetaDataBuilder();

  UserMetaDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _license_id = $v.license_id;
      _certificates = $v.certificates?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserMetaData other) {
    _$v = other as _$UserMetaData;
  }

  @override
  void update(void Function(UserMetaDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserMetaData build() => _build();

  _$UserMetaData _build() {
    _$UserMetaData _$result;
    try {
      _$result =
          _$v ??
          _$UserMetaData._(
            license_id: license_id,
            certificates: _certificates?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'certificates';
        _certificates?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UserMetaData',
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
