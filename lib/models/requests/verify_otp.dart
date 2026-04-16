import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:morningstar/models/serializers.dart';
part 'verify_otp.g.dart';


abstract class VerifyOtp implements Built<VerifyOtp, VerifyOtpBuilder> {
  VerifyOtp._();

  factory VerifyOtp([void Function(VerifyOtpBuilder b) updates]) = _$VerifyOtp;

  static void _initializeBuilder(VerifyOtpBuilder b) => b;


  String? get email;
  String? get otp;
  String? get type;


  static Serializer<VerifyOtp> get serializer => _$verifyOtpSerializer;

  static VerifyOtp? fromDynamic(dynamic json) {
    return serializers.deserializeWith(VerifyOtp.serializer, json);
  }

  static BuiltList<VerifyOtp> fromDynamics(List<dynamic> list) {
    return BuiltList<VerifyOtp>(list.map((json) => fromDynamic(json)));
  }

  Object? toDynamic() {
    return serializers.serializeWith(VerifyOtp.serializer, this);
  }
}
