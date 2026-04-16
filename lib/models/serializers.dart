// flutter pub run build_runner build --delete-conflicting-outputs

// ignore: unused_import

import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:morningstar/models/requests/forgot_password_request.dart';
import 'package:morningstar/models/requests/login_data.dart';
import 'package:morningstar/models/requests/login_request.dart';
import 'package:morningstar/models/requests/register_request.dart';
import 'package:morningstar/models/requests/reset_password_request.dart';
import 'package:morningstar/models/requests/verify_otp.dart';
import 'BuiltMapDynamicValueSerializer.dart';
import 'Role.dart';
import 'auth_response.dart';
import 'login_response.dart';
import 'auth_data.dart';

part 'serializers.g.dart';

@SerializersFor([
  // data
  BuiltList,
  BuiltMap,
  AuthData,
  BuiltMap,
  LoginRequest,
  ForgotPasswordRequest,
  VerifyOtp,
  ResetPasswordRequest,
  RegisterRequest,

])
final Serializers serializers =
    (_$serializers.toBuilder()
          ..add(BuiltMapDynamicValueSerializer())
          ..addPlugin(StandardJsonPlugin()))
        .build();
