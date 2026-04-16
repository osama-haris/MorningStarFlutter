import 'package:morningstar/bloc/forget_password/forgetpassword_event.dart';
import 'package:morningstar/bloc/socialLogin/SocialLoginEvent.dart';
import 'package:morningstar/models/ForgetPasswordResponse.dart';
import 'package:morningstar/models/auth_response.dart';
import 'package:morningstar/models/login_response.dart';
import 'package:morningstar/models/requests/change_password_request.dart';
import 'package:morningstar/models/requests/forgot_password_request.dart';
import 'package:morningstar/models/requests/login_request.dart';
import 'package:morningstar/models/requests/logout_request.dart';
import 'package:morningstar/models/requests/register_request.dart';
import 'package:morningstar/models/requests/reset_password_request.dart';
import 'package:morningstar/models/requests/verify_otp.dart';
import 'package:morningstar/utils/user_data_prefs.dart';

import '../../bloc/change_password/change_password_event.dart';
import '../../bloc/logout/logout_event.dart';
import '../../models/SocailUserResponse.dart';
import '../../models/requests/update_profile_request.dart';
import '../../models/user_detailResponse.dart';
import '../../utils/Config.dart';
import '../dio/api_service.dart';
import '../dio/api_response.dart';

class AuthRepository {
  final ApiService _api;

  AuthRepository(this._api);

  Future<ApiResponse<LoginResponse>> login(LoginRequest request) async {
    return _api.request<LoginResponse>(
      path: Config.LOGIN,
      method: ApiMethod.post,
      body: request.toDynamic(),
      parser: (json) {
        print("PARSER HIT 🔥");
        return LoginResponse.fromJson(json);
      },
    );
  }

  Future<ApiResponse<LoginResponse>> socialLogin(
    SocialLoginRequested request,
  ) async {
    return _api.request<LoginResponse>(
      path: Config.LOGIN,
      method: ApiMethod.post,
      body: request.toDynamic(),
      parser: (json) {
        print("PARSER HIT 🔥");
        return LoginResponse.fromJson(json);
      },
    );
  }

  Future<ApiResponse<AuthResponse>> register(RegisterRequest request) {
    return _api.request<AuthResponse>(
      path: Config.REGISTER,
      method: ApiMethod.post,
      body: request.toDynamic(), // specify POST here
      parser: (json) => AuthResponse.fromDynamic(json)!,
    );
  }

  Future<ApiResponse<dynamic>> verifyOtp(VerifyOtp request) {
    return _api.request<dynamic>(
      path: Config.VERIFY_OTP,
      method: ApiMethod.patch,
      body: request.toDynamic(), // specify POST here
      parser: (json) => json,
    );
  }

  // Future<ApiResponse<dynamic>> forgotPassword(ForgotPasswordRequest request) {
  //   return _api.request<dynamic>(
  //     path: Config.FORGOT_PASSWORD,
  //     method: ApiMethod.post,
  //     body: request.toDynamic(), // specify POST here
  //     parser: (json) => json,
  //   );
  // }
  Future<ApiResponse<ForgetPasswordResponse>> forgotPassword(
    ForgotPasswordRequest request,
  ) {
    return _api.request<ForgetPasswordResponse>(
      path: Config.FORGOT_PASSWORD,
      method: ApiMethod.post,
      body: request.toDynamic(), // specify POST here
      parser: (json) => ForgetPasswordResponse.fromJson(json),
    );
  }

  Future<ApiResponse<ForgetPasswordResponse>> resendOtp(ForgotPasswordRequest request) {
    return _api.request<ForgetPasswordResponse>(
      path: Config.FORGOT_PASSWORD,
      method: ApiMethod.post,
      body: request.toDynamic(), // specify POST here
      parser: (json) => ForgetPasswordResponse.fromJson(json),
    );
  }

  Future<ApiResponse<dynamic>> resetPassword(ResetPasswordRequest request) {
    return _api.request<dynamic>(
      path: Config.RESET_PASSWORD,
      method: ApiMethod.post,
      body: request.toDynamic(), // specify POST here
      parser: (json) => json,
    );
  }

  Future<ApiResponse<dynamic>> changePassword(
    ChangePasswordEventRequested request,
  ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<dynamic>(
      path: Config.CHANGE_PASSWORD,
      method: ApiMethod.patch,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: request.toJson(),
      // 🔥 YAHAN FIX
      parser: (json) => json,
    );
  }

  Future<ApiResponse<dynamic>> logout(LogoutRequested request) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<dynamic>(
      path: Config.LOGOUT,
      method: ApiMethod.patch,
      headers: {"Authorization": "Bearer $token"},
      body: request.toJson(),
      // ✅ directly pass Map
      parser: (json) => json,
    );
  }

  Future<ApiResponse<SocailUserResponse>> getUserDetails() async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<SocailUserResponse>(
      path: Config.GET_USER_DETAILS,
      // aapke config me endpoint define hona chahiye
      method: ApiMethod.get,
      headers: {
        "Authorization": "Bearer $token", // token header me pass
      },
      parser: (json) {
        print("PARSER HIT 🔥");
        return SocailUserResponse.fromJson(json);
      }, // ya agar aapka model hai to usse parse karein
    );
  }

  Future<ApiResponse<dynamic>> updateProfile(
    UpdateProfileRequest request,
  ) async {
    final formData = await request.toFormData();
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<dynamic>(
      path: Config.UPDATE_PROFILE,
      method: ApiMethod.patch,
      // or POST, depends on backend
      body: formData,
      headers: {
        "Content-Type": "multipart/form-data",
        "Authorization": "Bearer $token", // <-- FIXED LINE
      },
      parser: (json) => json,
      isFormData: true,
    );
  }
}
