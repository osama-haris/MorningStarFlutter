import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'reset_password_request.g.dart';


abstract class ResetPasswordRequest implements Built<ResetPasswordRequest, ResetPasswordRequestBuilder> {
  ResetPasswordRequest._();

  factory ResetPasswordRequest([void Function(ResetPasswordRequestBuilder b) updates]) = _$ResetPasswordRequest;

  static void _initializeBuilder(ResetPasswordRequestBuilder b) => b;


  String? get email;
  String? get newPassword;
  String? get confirmPassword;


  static Serializer<ResetPasswordRequest> get serializer => _$resetPasswordRequestSerializer;

  static ResetPasswordRequest? fromDynamic(dynamic json) {
    return serializers.deserializeWith(ResetPasswordRequest.serializer, json);
  }

  static BuiltList<ResetPasswordRequest> fromDynamics(List<dynamic> list) {
    return BuiltList<ResetPasswordRequest>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(ResetPasswordRequest.serializer, this);
  }
}
