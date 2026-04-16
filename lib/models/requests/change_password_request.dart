import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'change_password_request.g.dart';


abstract class ChangePasswordRequest implements Built<ChangePasswordRequest, ChangePasswordRequestBuilder> {
  ChangePasswordRequest._();

  factory ChangePasswordRequest([void Function(ChangePasswordRequestBuilder b) updates]) = _$ChangePasswordRequest;

  static void _initializeBuilder(ChangePasswordRequestBuilder b) => b;


  String? get old_password;
  String? get new_password;


  static Serializer<ChangePasswordRequest> get serializer => _$changePasswordRequestSerializer;

  static ChangePasswordRequest? fromDynamic(dynamic json) {
    return serializers.deserializeWith(ChangePasswordRequest.serializer, json);
  }

  static BuiltList<ChangePasswordRequest> fromDynamics(List<dynamic> list) {
    return BuiltList<ChangePasswordRequest>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(ChangePasswordRequest.serializer, this);
  }
}
