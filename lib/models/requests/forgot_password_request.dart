import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'forgot_password_request.g.dart';


abstract class ForgotPasswordRequest implements Built<ForgotPasswordRequest, ForgotPasswordRequestBuilder> {
  ForgotPasswordRequest._();

  factory ForgotPasswordRequest([void Function(ForgotPasswordRequestBuilder b) updates]) = _$ForgotPasswordRequest;

  static void _initializeBuilder(ForgotPasswordRequestBuilder b) => b;


  String? get email;


  static Serializer<ForgotPasswordRequest> get serializer => _$forgotPasswordRequestSerializer;

  static ForgotPasswordRequest? fromDynamic(dynamic json) {
    return serializers.deserializeWith(ForgotPasswordRequest.serializer, json);
  }

  static BuiltList<ForgotPasswordRequest> fromDynamics(List<dynamic> list) {
    return BuiltList<ForgotPasswordRequest>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(ForgotPasswordRequest.serializer, this);
  }
}
