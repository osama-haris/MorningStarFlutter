import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';

part 'auth_data.g.dart';

abstract class AuthData implements Built<AuthData, AuthDataBuilder> {
  AuthData._();

  factory AuthData([void Function(AuthDataBuilder b) updates]) = _$AuthData;

  static void _initializeBuilder(AuthDataBuilder b) => b;

  bool? get is_notification;

  bool? get is_active;

  int? get id;

  String? get full_name;

  String? get email;

  String? get password;

  String? get phone;

  bool? get profile_complete;

  BuiltList<String>? get fcm_token;

  String? get otp_code;

  String? get otp_expiry;

  bool? get otp_verify;

  bool? get is_verified;

  String? get account_type;

  int? get role_id;

  String? get updatedAt;

  String? get createdAt;

  String? get picture;

  String? get customer_id;

  String? get gender;

  String? get deleted_at;

  String? get created_at;

  String? get updated_at;

  static Serializer<AuthData> get serializer => _$authDataSerializer;

  static AuthData? fromDynamic(dynamic json) {
    return serializers.deserializeWith(AuthData.serializer, json);
  }

  static BuiltList<AuthData> fromDynamics(List<dynamic> list) {
    return BuiltList<AuthData>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(AuthData.serializer, this);
  }
}
