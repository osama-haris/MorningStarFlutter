import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'register_request.g.dart';


abstract class RegisterRequest implements Built<RegisterRequest, RegisterRequestBuilder> {
  RegisterRequest._();

  factory RegisterRequest([void Function(RegisterRequestBuilder b) updates]) = _$RegisterRequest;

  static void _initializeBuilder(RegisterRequestBuilder b) => b;


  String? get full_name;
  String? get email;
  String? get password;
  String? get phone;
  String? get fcm_token;


  static Serializer<RegisterRequest> get serializer => _$registerRequestSerializer;

  static RegisterRequest? fromDynamic(dynamic json) {
    return serializers.deserializeWith(RegisterRequest.serializer, json);
  }

  static BuiltList<RegisterRequest> fromDynamics(List<dynamic> list) {
    return BuiltList<RegisterRequest>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(RegisterRequest.serializer, this);
  }
}
