import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'login_request.g.dart';


abstract class LoginRequest implements Built<LoginRequest, LoginRequestBuilder> {
  LoginRequest._();

  factory LoginRequest([void Function(LoginRequestBuilder b) updates]) = _$LoginRequest;

  static void _initializeBuilder(LoginRequestBuilder b) => b;


  String? get email;
  String? get password;
  String? get account_type;


  static Serializer<LoginRequest> get serializer => _$loginRequestSerializer;

  static LoginRequest? fromDynamic(dynamic json) {
    return serializers.deserializeWith(LoginRequest.serializer, json);
  }

  static BuiltList<LoginRequest> fromDynamics(List<dynamic> list) {
    return BuiltList<LoginRequest>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(LoginRequest.serializer, this);
  }
}
