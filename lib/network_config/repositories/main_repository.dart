import 'package:morningstar/models/AppliedPropertyResponse.dart';
import 'package:morningstar/models/CompletedInspectionSignatureResponse.dart';
import 'package:morningstar/models/CreateInspectionResponse.dart';
import 'package:morningstar/models/CreatedInspectionResponse.dart';
import 'package:morningstar/models/MyApplicationsResponse.dart';
import 'package:morningstar/models/auth_response.dart';
import 'package:morningstar/models/login_response.dart';
import 'package:morningstar/models/requests/change_password_request.dart';
import 'package:morningstar/models/requests/forgot_password_request.dart';
import 'package:morningstar/models/requests/login_request.dart';
import 'package:morningstar/models/requests/logout_request.dart';
import 'package:morningstar/models/requests/register_request.dart';
import 'package:morningstar/models/requests/reset_password_request.dart';
import 'package:morningstar/models/requests/verify_otp.dart';

import '../../bloc/completeInspectionsSignature/CompleteInspectionSignatureEvent.dart';
import '../../bloc/createinspection/CreateInspectionEvent.dart';
import '../../bloc/inspectionRequest/InspectionRequestedEvent.dart';
import '../../bloc/startInspection/StartInspectionEvent.dart';
import '../../bloc/subscription/purchasesubscription/PurchaseSubscriptionEvent.dart';
import '../../models/ActiveSubscription.dart';
import '../../models/ActiveSubscriptionResponse.dart';
import '../../models/CancelSubscriptionResponse.dart';
import '../../models/InspectionDetailResponse.dart';
import '../../models/InspectionRequest.dart';
import '../../models/InspectionResponse.dart';
import '../../models/PackageListResponse.dart';
import '../../utils/Config.dart';
import '../../utils/user_data_prefs.dart';
import '../dio/api_service.dart';
import '../dio/api_response.dart';

class MainRepository {
  final ApiService _api;

  MainRepository(this._api);

  Future<ApiResponse<InspectionResponse>> getInspectionsList() async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<InspectionResponse>(
      path: Config.GET_ALL_PROPERTIES_REQUEST,
      method: ApiMethod.get,
      headers: {
        "Authorization": "Bearer $token", // token header me pass
      },
      parser: (json) {
        print("PARSER HIT 🔥");
        return InspectionResponse.fromJson(json);
      },
    );
  }

  Future<ApiResponse<PackageListResponse>> getAllPackages() async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<PackageListResponse>(
      path: Config.GETALLPACKAGES_REQUEST,
      method: ApiMethod.get,
      headers: {
        "Authorization": "Bearer $token", // token header me pass
      },
      parser: (json) {
        print("PARSER HIT 🔥");
        return PackageListResponse.fromJson(json);
      },
    );
  }

  Future<ApiResponse<MyApplicationsResponse>> getApplicationsList(
    bool assigned,
  ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<MyApplicationsResponse>(
      path: "${Config.MYAPPLICATIONS_REQUEST}?assigned=$assigned",
      method: ApiMethod.get,
      headers: {
        "Authorization": "Bearer $token", // token header me pass
      },
      parser: (json) {
        print("PARSER HIT 🔥");
        return MyApplicationsResponse.fromJson(json);
      },
    );
  }

  Future<ApiResponse<ActiveSubscriptionResponse>> getMySubscriptions() async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<ActiveSubscriptionResponse>(
      path: Config.GET_MY_SUBSCRIPTION_PLAN_REQUEST,
      method: ApiMethod.get,
      headers: {"Authorization": "Bearer $token"},
      parser: (json) => ActiveSubscriptionResponse.fromJson(json),
    );
  }

  Future<ApiResponse<InspectionDetailResponse>> getInspectionDetail(
    String id,
  ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<InspectionDetailResponse>(
      path: "${Config.INSPECTION_DETAIL_REQUEST}?id=$id",
      // id query me pass ho gayi
      method: ApiMethod.get,
      headers: {"Authorization": "Bearer $token"},
      // queryParams: {"id": id},
      parser: (json) => InspectionDetailResponse.fromJson(json),
    );
  }

  Future<ApiResponse<CancelSubscriptionResponse>> cancelSubscription(
      String id,
      ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<CancelSubscriptionResponse>(
      path: "${Config.CANCEL_SUBSCRIPTION}?id=$id",
      // id query me pass ho gayi
      method: ApiMethod.delete,
      headers: {"Authorization": "Bearer $token"},
      // queryParams: {"id": id},
      parser: (json) => CancelSubscriptionResponse.fromJson(json),
    );
  }




  Future<ApiResponse<CreatedInspectionResponse>> getCreatedInspectionDetail(
    int id,
  ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<CreatedInspectionResponse>(
      path: "${Config.INSPECTIONCREATED_DETAIL_REQUEST}?id=$id",
      method: ApiMethod.get,
      headers: {"Authorization": "Bearer $token"},
      // queryParams: {"id": id},
      parser: (json) => CreatedInspectionResponse.fromJson(json),
    );
  }

  Future<ApiResponse<AppliedPropertyResponse>> inspectionSubmitRequest(
    InspectionRequested request,
  ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<AppliedPropertyResponse>(
      path: Config.APPLY_FOR_INSPECTION,
      method: ApiMethod.post,
      headers: {"Authorization": "Bearer $token"},
      body: request.toJson(),
      // ✅ directly pass Map
      parser: (json) => AppliedPropertyResponse.fromJson(json),
    );
  }

  Future<ApiResponse<dynamic>> buySubscription(
    purchaseSubscriptionRequest request,
  ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<dynamic>(
      path: Config.BUY_SUBSCRIPTIONS,
      method: ApiMethod.post,
      headers: {"Authorization": "Bearer $token"},
      body: request.toJson(),
      // ✅ directly pass Map
      parser: (json) => json,
    );
  }

  Future<ApiResponse<dynamic>> startInspection(
    StartInspectionRequest request,
  ) async {
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<dynamic>(
      path: Config.START_INSPECTION,
      method: ApiMethod.patch,
      headers: {"Authorization": "Bearer $token"},
      body: request.toJson(),
      // ✅ directly pass Map
      parser: (json) => json,
    );
  }

  Future<ApiResponse<CreateInspectionResponse>> createInspection(
    CreateInspectionRequest request,
  ) async {
    final formData = await request.toFormData();
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<CreateInspectionResponse>(
      path: Config.CREATE_INSPECTION,
      method: ApiMethod.post,
      // or POST, depends on backend
      body: formData,
      headers: {
        // "Content-Type": "multipart/form-data",
        "Authorization": "Bearer $token", // <-- FIXED LINE
      },
      parser: (json) => CreateInspectionResponse.fromJson(json),
      isFormData: true,
    );
  }

  Future<ApiResponse<CompletedInspectionSignatureResponse>>
  completedInspectionSignature(CompleteInspectionSignRequest request) async {
    final formData = await request.toFormData();
    final token = await UserPrefsHelper.getAuthToken();

    return _api.request<CompletedInspectionSignatureResponse>(
      path: Config.COMPLETED_INSPECTION_SIGNATURE,
      method: ApiMethod.patch,
      // or POST, depends on backend
      body: formData,
      headers: {
        // "Content-Type": "multipart/form-data",
        "Authorization": "Bearer $token", // <-- FIXED LINE
      },
      parser: (json) => CompletedInspectionSignatureResponse.fromJson(json),
      isFormData: true,
    );
  }
}
