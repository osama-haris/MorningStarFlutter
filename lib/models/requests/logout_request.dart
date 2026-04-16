import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'logout_request.g.dart';


abstract class LogoutRequest implements Built<LogoutRequest, LogoutRequestBuilder> {
  LogoutRequest._();

  factory LogoutRequest([void Function(LogoutRequestBuilder b) updates]) = _$LogoutRequest;

  static void _initializeBuilder(LogoutRequestBuilder b) => b;


  String? get fcm_token;


  static Serializer<LogoutRequest> get serializer => _$logoutRequestSerializer;

  static LogoutRequest? fromDynamic(dynamic json) {
    return serializers.deserializeWith(LogoutRequest.serializer, json);
  }

  static BuiltList<LogoutRequest> fromDynamics(List<dynamic> list) {
    return BuiltList<LogoutRequest>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(LogoutRequest.serializer, this);
  }
}
