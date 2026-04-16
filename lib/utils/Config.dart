class Config {
  Config._();

  static const DESIGN_WIDTH = 390.0;
  static const DESIGN_HEIGHT = 868.0;

   static const BASE_URL = "https://api-morningstar.logecs.com";

  static const ABOUT_US_ROUTE = "/aboutUsRoute";

  static const AUTH = "/api/v1/auth/";
  static const MAIN = "/api/v1/inspection/";

  //  paths  //
  static const LOGIN = "/api/v1/auth/login";
  static const REGISTER = "/api/v1/auth/register";
  static const VERIFY_OTP = "/api/v1/auth/verify-otp";
  static const FORGOT_PASSWORD = "/api/v1/auth/forgot-password";
  static const RESET_PASSWORD = "/api/v1/auth/reset-password";
  static const UPDATE_PROFILE = "/api/v1/user/update-profile";
  static const GET_USER_DETAILS = "/api/v1/user/get-user-details";

  //////////inpscection related paths //////////
  static const INSPECTION_REQUEST = "/api/v1/inspection/get-inspection-request";
  static const GET_ALL_PROPERTIES_REQUEST = "/api/v1/property/get-properties";
  static const INSPECTION_DETAIL_REQUEST = "/api/v1/property/get-details";
  static const INSPECTIONCREATED_DETAIL_REQUEST =
      "/api/v1/inspection/get-inspection-details";
  static const INSPECTION_SUBMIT_REQUEST =
      "/api/v1/inspection/respond-assignment";
  static const MYAPPLICATIONS_REQUEST =
      "/api/v1/property-application/my-applications";
  static const APPLY_FOR_INSPECTION =
      "/api/v1/property-application/apply-inspection";
  static const START_INSPECTION = "/api/v1/inspection/start-inspection";
  static const CREATE_INSPECTION = "/api/v1/inspection/create-inspection";
  static const COMPLETED_INSPECTION_SIGNATURE =
      "/api/v1/inspection/upload-completion-signatures";

  ///////// subscription related paths //////////
  static const GETALLPACKAGES_REQUEST = "/api/v1/packages/get-all";
  static const GET_MY_SUBSCRIPTION_PLAN_REQUEST =
      "/api/v1/subscriptions/active";

  static const BUY_SUBSCRIPTIONS = "/api/v1/subscriptions/purchase";
  static const CANCEL_SUBSCRIPTION = "/api/v1/subscriptions/cancel";

  static const LOGOUT = "/api/v1/auth/logout";
  static const REFRESH_TOKEN = "/api/v1/auth/refresh-token";
  static const CHANGE_PASSWORD = "/api/v1/auth/change-password";
}
