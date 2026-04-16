import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:morningstar/bloc/change_password/change_password_bloc.dart';
import 'package:morningstar/bloc/logout/logout_bloc.dart';
import 'package:morningstar/bloc/socialLogin/SocialLoginBloc.dart';
import 'package:morningstar/bloc/subscription/activesubscription/activeSubscriptionBloc.dart';
import 'package:morningstar/bloc/subscription/cancelSubscription/cancelSubscriptionBloc.dart';
import 'package:morningstar/bloc/subscription/getAllPackagesBloc.dart';
import 'package:morningstar/models/token_storage.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'package:morningstar/routes/app_routes.dart';
import 'package:morningstar/routes/navigation_service.dart';
import 'package:morningstar/services/ConnectivityProvider.dart';
import 'package:morningstar/services/FirebaseNotificationHandler.dart';
import 'package:morningstar/ui/SplashScreen.dart';
import 'package:morningstar/ui/Subscription/ActiveSubscriptionScreen.dart';
import 'package:morningstar/ui/Subscription/SubscriptionScreen.dart';
import 'package:morningstar/ui/auth/EditProfileScreen.dart';
import 'package:morningstar/ui/auth/ForgetPasswordScreen.dart';
import 'package:morningstar/ui/auth/LoginScreen.dart';
import 'package:morningstar/ui/auth/OtpScreen.dart';
import 'package:morningstar/ui/auth/ProfileSetupScreen.dart';
import 'package:morningstar/ui/auth/ResetPasswordScreen.dart';
import 'package:morningstar/ui/auth/SignUpScreen.dart';
import 'package:morningstar/ui/home/HomeScreen.dart';
import 'package:morningstar/ui/setting/ChangePasswordScreen.dart';
import 'package:morningstar/ui/setting/SettingScreen.dart';
import 'package:morningstar/utils/Config.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:morningstar/utils/user_data_prefs.dart';
import 'package:provider/provider.dart';
import 'bloc/edit_profile/edit_profile_Bloc.dart';
import 'bloc/forget_password/forgetpassword_bloc.dart';
import 'bloc/inspection/getInspectionListBloc.dart';
import 'bloc/inspectionRequest/InspectionRequestedBloc.dart';
import 'bloc/login/login_bloc.dart';
import 'bloc/profile_setup/profile_setup_bloc.dart';
import 'bloc/sign_up/signUp_bloc.dart';
import 'bloc/user/get_userDetialBloc.dart';
import 'const.dart';
import 'network_config/dio/api_service.dart';
import 'network_config/dio/dio.dart';
import 'network_config/repositories/auth_repository.dart';

// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseNotificationHandler.init();
  DioClient.init(baseUrl: Config.BASE_URL, tokenStorage: TokenStorage());
  Stripe.publishableKey = stripePublishablekey;
  await Stripe.instance.applySettings();

  final bool isFirstLaunch = await UserPrefsHelper.isFirstLaunch();
  String initialRoute;

  if (isFirstLaunch) {
    initialRoute = AppRoutes.splash;
    await UserPrefsHelper.setFirstLaunchDone(); // mark splash shown
  } else {
    final token = await UserPrefsHelper.getAuthToken();
    initialRoute =
        (token == null || token.isEmpty) ? AppRoutes.login : AppRoutes.home;
  }

  runApp(
      ChangeNotifierProvider(
        create: (_) => ConnectivityProvider()..startMonitoring(),
        child: MyApp(initialRoute: initialRoute),
      ));

      // MyApp(initialRoute: initialRoute));
}

class MyApp extends StatefulWidget {
  final String initialRoute;

  MyApp({super.key, required this.initialRoute});

  static const Color primaryRed = Color(0xFFE01818);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final Connectivity _connectivity;
  bool _isOffline = false;

  @override
  void initState() {
    super.initState();
    _connectivity = Connectivity();
    _connectivity.onConnectivityChanged.listen((result) {
      setState(() {
        _isOffline = result == ConnectivityResult.none;
      });
      if (_isOffline) {
        ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
          const SnackBar(
            content: Text("No internet connection"),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = ThemeData.light().textTheme;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      title: 'MorningStar',
      builder: EasyLoading.init(),
      initialRoute: widget.initialRoute,
      routes: {
        AppRoutes.login:
            (context) => MultiBlocProvider(
              providers: [
                BlocProvider<LoginBloc>(
                  create: (_) => LoginBloc(AuthRepository(ApiService())),
                ),
                BlocProvider<SocialLoginBloc>(
                  create: (_) => SocialLoginBloc(AuthRepository(ApiService())),
                ),
              ],
              child: LoginScreen(),
            ),
        AppRoutes.signup:
            (context) => BlocProvider(
              create: (_) => SignupBloc(AuthRepository(ApiService())),
              child: SignUpScreen(),
            ),
        AppRoutes.forgotPassword:
            (context) => BlocProvider(
              create: (_) => ForgetPasswordBloc(AuthRepository(ApiService())),
              child: Forgetpasswordscreen(),
            ),
        AppRoutes.resetPassword: (context) => ResetPasswordScreen(),
        AppRoutes.otp: (context) => OtpScreen(),
        AppRoutes.home:
            (context) => MultiBlocProvider(
              providers: [
                BlocProvider<getInspectionListBloc>(
                  create:
                      (_) =>
                          getInspectionListBloc(MainRepository(ApiService())),
                ),
                BlocProvider<InspectionRequestedBloc>(
                  create:
                      (_) =>
                          InspectionRequestedBloc(MainRepository(ApiService())),
                ),
              ],
              child: HomeScreen(),
            ),
        AppRoutes.subscription:
            (context) => BlocProvider(
              create: (_) => getAllPackagesBloc(MainRepository(ApiService())),
              child: SubscriptionScreen(),
            ),
        AppRoutes.splash: (context) => SplashScreen(),

        AppRoutes.profile:
            (context) => BlocProvider(
              create: (_) => ProfileSetupBloc(AuthRepository(ApiService())),
              child: ProfileSetupScreen(),
            ),

        AppRoutes.settings:
            (context) => BlocProvider(
              create: (_) => LogoutBloc(AuthRepository(ApiService())),
              child: SettingsScreen(),
            ),
        AppRoutes.profile_edit:
            (context) => MultiBlocProvider(
              providers: [
                BlocProvider<UserDetailBloc>(
                  create: (_) => UserDetailBloc(AuthRepository(ApiService())),
                ),
                BlocProvider<EditProfileBloc>(
                  create: (_) => EditProfileBloc(AuthRepository(ApiService())),
                ),
              ],
              child: EditProfileScreen(),
            ),
        AppRoutes.change_password:
            (context) => BlocProvider(
              create: (_) => ChangePasswordBloc(AuthRepository(ApiService())),
              child: ChangePasswordScreen(),
            ),
        AppRoutes.my_active_subscriptions:
            (context) => MultiBlocProvider(
              providers: [
                BlocProvider<activeSubscriptionBloc>(
                  create:
                      (_) =>
                          activeSubscriptionBloc(MainRepository(ApiService())),
                ),
                BlocProvider<cancelSubscriptionBloc>(
                  create:
                      (_) =>
                          cancelSubscriptionBloc(MainRepository(ApiService())),
                ),
              ],
              child: ActiveSubscriptionScreen(),
            ),
      },
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: MyApp.primaryRed,
        fontFamily: 'Manrope',
        colorScheme: ColorScheme.fromSeed(
          seedColor: MyApp.primaryRed,
          primary: MyApp.primaryRed,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: MyApp.primaryRed, width: 1.4),
          ),
        ),
        textTheme: baseTextTheme.copyWith(
          titleLarge: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          bodyMedium: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
