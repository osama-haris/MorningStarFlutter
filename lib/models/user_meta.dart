import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'user_meta_data.dart';
import 'serializers.dart';

part 'user_meta.g.dart';

abstract class UserMeta implements Built<UserMeta, UserMetaBuilder> {
  UserMeta._();

  factory UserMeta([void Function(UserMetaBuilder b) updates]) = _$UserMeta;

  int? get id;
  int? get user_id;
  UserMetaData? get meta;
  String? get createdAt;
  String? get updatedAt;

  static Serializer<UserMeta> get serializer => _$userMetaSerializer;

  static UserMeta? fromDynamic(dynamic json) {
    return serializers.deserializeWith(serializer, json);
  }
}
