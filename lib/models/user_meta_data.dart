import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'serializers.dart';

part 'user_meta_data.g.dart';

abstract class UserMetaData
    implements Built<UserMetaData, UserMetaDataBuilder> {
  UserMetaData._();

  factory UserMetaData(
      [void Function(UserMetaDataBuilder b) updates]) =
  _$UserMetaData;

  String? get license_id;
  BuiltList<String>? get certificates;

  static Serializer<UserMetaData> get serializer =>
      _$userMetaDataSerializer;

  static UserMetaData? fromDynamic(dynamic json) {
    return serializers.deserializeWith(serializer, json);
  }
}
