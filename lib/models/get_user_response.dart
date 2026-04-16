import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/user.dart' show User;
import 'serializers.dart';
part 'get_user_response.g.dart';


abstract class GetUserResponse
    implements Built<GetUserResponse, GetUserResponseBuilder> {
  GetUserResponse._();

  factory GetUserResponse(
      [void Function(GetUserResponseBuilder b) updates]) =
  _$GetUserResponse;

  User? get user;

  static Serializer<GetUserResponse> get serializer =>
      _$getUserResponseSerializer;

  static GetUserResponse? fromDynamic(dynamic json) {
    return serializers.deserializeWith(serializer, json);
  }
}
