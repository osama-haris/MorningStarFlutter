import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/auth_data.dart';
import 'package:morningstar/models/serializers.dart';
part 'auth_response.g.dart';

abstract class AuthResponse implements Built<AuthResponse, AuthResponseBuilder> {
  AuthResponse._();


  factory AuthResponse([void Function(AuthResponseBuilder b) updates]) = _$AuthResponse;

  static void _initializeBuilder(AuthResponseBuilder b) => b;

  String? get message;
  AuthData? get data;
  String? get access_token;
  String? get refresh_token;

  static Serializer<AuthResponse> get serializer => _$authResponseSerializer;

  static AuthResponse? fromDynamic(dynamic json) {
    return serializers.deserializeWith(AuthResponse.serializer, json);
  }

  static BuiltList<AuthResponse> fromDynamics(List<dynamic> list) {
    return BuiltList<AuthResponse>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(AuthResponse.serializer, this);
  }
}
