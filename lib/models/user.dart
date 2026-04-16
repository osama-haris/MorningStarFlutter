import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'user_meta.dart';
import 'serializers.dart';
part 'user.g.dart';

abstract class User implements Built<User, UserBuilder> {
  User._();

  factory User([void Function(UserBuilder b) updates]) = _$User;

  int? get id;
  String? get full_name;
  String? get email;
  int? get role_id;
  String? get picture;
  String? get account_type;
  String? get customer_id;
  String? get phone;
  BuiltList<String>? get fcm_token;
  bool? get is_notification;
  bool? get is_active;
  String? get createdAt;
  String? get updatedAt;

  @BuiltValueField(wireName: 'user_meta')
  BuiltList<UserMeta>? get userMeta;

  static Serializer<User> get serializer => _$userSerializer;

  static User? fromDynamic(dynamic json) {
    return serializers.deserializeWith(serializer, json);
  }
}
