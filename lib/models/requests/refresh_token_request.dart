import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'refresh_token_request.g.dart';


abstract class RefreshTokenRequest implements Built<RefreshTokenRequest, RefreshTokenRequestBuilder> {
  RefreshTokenRequest._();

  factory RefreshTokenRequest([void Function(RefreshTokenRequestBuilder b) updates]) = _$RefreshTokenRequest;

  static void _initializeBuilder(RefreshTokenRequestBuilder b) => b;


  String? get fcm_token;


  static Serializer<RefreshTokenRequest> get serializer => _$refreshTokenRequestSerializer;

  static RefreshTokenRequest? fromDynamic(dynamic json) {
    return serializers.deserializeWith(RefreshTokenRequest.serializer, json);
  }

  static BuiltList<RefreshTokenRequest> fromDynamics(List<dynamic> list) {
    return BuiltList<RefreshTokenRequest>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(RefreshTokenRequest.serializer, this);
  }
}
