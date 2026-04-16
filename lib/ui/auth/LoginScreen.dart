import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:morningstar/bloc/profile_setup/profile_setup_bloc.dart';
import 'package:morningstar/bloc/socialLogin/SocialLoginBloc.dart';
import 'package:morningstar/bloc/socialLogin/SocialLoginEvent.dart';
import 'package:morningstar/bloc/socialLogin/SocialLoginState.dart';
import 'package:morningstar/bloc/subscription/getAllPackagesBloc.dart';
import 'package:morningstar/models/token_storage.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'package:morningstar/routes/app_routes.dart';
import 'package:morningstar/ui/auth/ProfileSetupScreen.dart';

import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';
import '../../bloc/inspection/getInspectionListBloc.dart';
import '../../bloc/login/login_bloc.dart';
import '../../bloc/login/login_event.dart';
import '../../bloc/login/login_state.dart';
import '../../bloc/resend_otp/resend_otp_block.dart';
import '../../bloc/verify_otp/verifyOtp_bloc.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/auth_repository.dart';
import '../../utils/NetworkUtils.dart';
import '../../utils/user_data_prefs.dart';
import '../../widget/AuthTextField.dart';
import '../Subscription/SubscriptionScreen.dart';
import '../home/HomeScreen.dart';
import 'OtpScreen.dart'; // Is file mein EmailAuthTextField & PasswordAuthTextField bhi hain

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();

  void _handleGoogleSignIn() async {
    AppLoader.show();
    final accessToken = await signInWithGoogle();
    if (accessToken == null) {
      AppLoader.dismiss();
      context.showSnackBar("Google login failed.");
      return;
    }
    final deviceToken = await getDeviceToken(); // or your logic

    AppLoader.dismiss();

    context.read<SocialLoginBloc>().add(
      SocialLoginRequested(
        access_key: accessToken,
        deviceToken: deviceToken ?? '',
        accountType: "Google",
      ),
    );
  }

  Future<String?> signInWithGoogle() async {
    final googleSignIn = GoogleSignIn(scopes: ['email']);

    try {
      final GoogleSignInAccount? account = await googleSignIn.signIn();

      if (account == null) return null;

      final GoogleSignInAuthentication auth = await account.authentication;

      final accessToken = auth.accessToken;
      final idToken = auth.idToken;

      print("Access Token: $accessToken");
      print("ID Token: $idToken");

      return idToken; // 👈 important
    } catch (e) {
      print("Google Sign In Error: $e");
      return null;
    }
  }

  Future<String?> getDeviceToken() async {
    return await FirebaseMessaging.instance.getToken();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    context.read<LoginBloc>().add(
      LoginRequested(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text.trim(),
        accountType: "Email",
      ),
    );
  }
  void _forgotPassword() {
    Navigator.pushNamed(context, AppRoutes.forgotPassword);
  }

  void _appleLogin() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Apple Sign-In Placeholder')));
  }

  void _signUp() {
    Navigator.pushNamed(context, AppRoutes.signup);
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryRed,
        elevation: 0,
        centerTitle: false,
        toolbarHeight: 10,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Color(0xFFE01818),
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // TOP GAP (Responsive)
                    Builder(
                      builder: (context) {
                        final screenH = MediaQuery.of(context).size.height;
                        final double topGap = (screenH * 0.07).clamp(40, 80);
                        return SizedBox(height: topGap);
                      },
                    ),

                    Text(
                      'Welcome to\nSprinkleme ITM Fire Protection',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        color: Colors.black.withOpacity(.87),
                        fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Enter your registered email address to receive instructions on resetting your password',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                        color: Colors.black.withOpacity(.87),
                        fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
                      ),
                    ),
                    const SizedBox(height: 28),
                    EmailAuthTextField(
                      controller: _emailCtrl,
                      asset: 'assets/images/pngs/sms.png',
                      // default already set; uncomment if custom path
                      label: 'Email Address*', // optional override
                    ),
                    const SizedBox(height: 16),

                    PasswordAuthTextField(
                      controller: _passCtrl,
                      lockAsset: 'assets/images/pngs/lock.png',
                      eyeAsset: 'assets/images/pngs/eye_open.png',
                      eyeOffAsset: 'assets/images/pngs/eye_slash.png',
                      // label: 'Password*', // optional override
                      minLength: 6,
                    ),
                    const SizedBox(height: 8),

                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: _forgotPassword,
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: primaryRed,
                            fontSize: 13,
                            fontWeight: FontWeight.w300,
                            fontFamily:
                                'assets/fonts/Manrope/Manrope-Regular.ttf',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Stack(
                      children: [
                        // Login Button with BlocConsumer
                        BlocConsumer<LoginBloc, LoginState>(
                          listener: (context, state) async {
                            if (state is LoginSuccess) {
                              AppLoader.dismiss();

                              context.showSnackBar(state.data.message,isSuccess: true);
                              await UserPrefsHelper.setAuthToken(
                                state.data.accessToken,
                              );
                              await TokenStorage().saveAccessToken(
                                state.data.accessToken,
                              );

                              await TokenStorage().saveRefreshToken(
                                state.data.refreshToken,
                              );

                              print(
                                "ACCESS TOKEN FROM STORAGE: ${await TokenStorage().getAccessToken()}",
                              );
                              print(
                                "REFRESH TOKEN FROM STORAGE: ${await TokenStorage().getRefreshToken()}",
                              );

                              await UserPrefsHelper.setAuthData(state.data);

                              final userData = state.data.data;
                              if (userData?.profileComplete == false) {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder:
                                        (_) => BlocProvider(
                                          create:
                                              (_) => ProfileSetupBloc(
                                                AuthRepository(ApiService()),
                                              ),
                                          child: ProfileSetupScreen(),
                                        ),
                                  ),
                                );
                                return;
                              }

                              if (userData?.subscription == null) {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder:
                                        (_) => BlocProvider(
                                          create:
                                              (_) => getAllPackagesBloc(
                                                MainRepository(ApiService()),
                                              ),
                                          child:
                                              SubscriptionScreen(),
                                        ),
                                  ),
                                );
                                return;
                              }

                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder:
                                      (_) => BlocProvider(
                                        create:
                                            (_) => getInspectionListBloc(
                                              MainRepository(ApiService()),
                                            ),
                                        child: HomeScreen(),
                                      ),
                                ),
                              );
                            }

                            if (state is LoginLoading) {
                              AppLoader.show();
                            } // hide loader
                            if(state is LoginStateNetworkError)
                              {
                                context.showSnackBar("There is no Internet Please check",isSuccess: false);
                                AppLoader.dismiss();
                              }

                            if (state is LoginFailure) {
                              if (state.statusCode == 400) {
                                AppLoader.dismiss();
                                context.showSnackBar(state.error);
                                return;
                              }
                              if (state.statusCode == 403) {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder:
                                        (_) => MultiBlocProvider(
                                          providers: [
                                            BlocProvider<VerifyOtpBloc>(
                                              create:
                                                  (_) => VerifyOtpBloc(
                                                    AuthRepository(
                                                      ApiService(),
                                                    ),
                                                  ),
                                            ),
                                            BlocProvider<ResendOtpBloc>(
                                              create:
                                                  (_) => ResendOtpBloc(
                                                    AuthRepository(
                                                      ApiService(),
                                                    ),
                                                  ),
                                            ),
                                          ],
                                          child: OtpScreen(),
                                        ),
                                    settings: RouteSettings(
                                      arguments: {
                                        'email': _emailCtrl.text.toString(),
                                        'isFromSignUp': false,
                                      },
                                    ),
                                  ),
                                );
                              }
                            }

                            if (state is LoginServerFailure) {
                              ////"Invalid credentials" for 400
                              if (state.statusCode == 400) {
                                AppLoader.dismiss();
                                context.showSnackBar(state.error);
                              } else if (state.statusCode == 403) {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder:
                                        (_) => MultiBlocProvider(
                                          providers: [
                                            BlocProvider<VerifyOtpBloc>(
                                              create:
                                                  (_) => VerifyOtpBloc(
                                                    AuthRepository(
                                                      ApiService(),
                                                    ),
                                                  ),
                                            ),
                                            BlocProvider<ResendOtpBloc>(
                                              create:
                                                  (_) => ResendOtpBloc(
                                                    AuthRepository(
                                                      ApiService(),
                                                    ),
                                                  ),
                                            ),
                                          ],
                                          child: OtpScreen(),
                                        ),
                                    settings: RouteSettings(
                                      arguments: {
                                        'email': _emailCtrl.text.toString(),
                                        'isFromSignUp': true,
                                      },
                                    ),
                                  ),
                                );
                              } else {
                                AppLoader.dismiss();
                                context.showSnackBar(state.error);
                              }
                            }
                          },
                          builder: (context, state) {
                            return SizedBox(
                              height: 50,
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryRed,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: _submit,
                                child: Text(
                                  "Login",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom section
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          color: Colors.black.withOpacity(.12),
                          margin: const EdgeInsets.only(right: 12),
                        ),
                      ),
                      Text(
                        'Or Continue With',
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily:
                              'assets/fonts/Manrope/Manrope-Regular.ttf',
                          color: Colors.black.withOpacity(.55),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: Colors.black.withOpacity(.12),
                          margin: const EdgeInsets.only(left: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  BlocConsumer<SocialLoginBloc, SocialLoginState>(
                    listener: (context, state) async {
                      if (state is SocialLoginLoading) {
                        AppLoader.show();
                      } // hide loader

                      if (state is SocialLoginFailure) {
                        if (state.statusCode == 400) {
                          AppLoader.dismiss();
                          context.showSnackBar(state.error);
                          return;
                        }
                      }
                      if (state is SocialLoginServerFailure) {
                        AppLoader.dismiss();
                        context.showSnackBar(state.error);
                      }
                      if (state is SocialLoginSuccess) {
                        AppLoader.dismiss();
                        context.showSnackBar(
                          "Login successful via ${state.data.data?.accountType}",isSuccess: true
                        );
                        await UserPrefsHelper.setAuthToken(
                          state.data.accessToken,
                        );
                        await UserPrefsHelper.setAuthData(state.data);

                        final userData = state.data.data;
                        if (userData?.subscription == null) {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder:
                                  (_) => BlocProvider(
                                    create:
                                        (_) => getAllPackagesBloc(
                                          MainRepository(ApiService()),
                                        ),
                                    child:
                                        SubscriptionScreen(),
                                  ),
                            ),
                          );
                          return;
                        }

                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder:
                                (_) => BlocProvider(
                                  create:
                                      (_) => getInspectionListBloc(
                                        MainRepository(ApiService()),
                                      ),
                                  child: HomeScreen(),
                                ),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _IconSocialButton(
                            asset: 'assets/images/pngs/google_icon.png',
                            onTap: _handleGoogleSignIn,
                          ),
                          const SizedBox(width: 20),
                          _IconSocialButton(
                            asset: 'assets/images/pngs/apple_icon.png',
                            onTap: _appleLogin,
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 18),
                  RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: TextStyle(
                        fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',

                        color: Colors.black.withOpacity(.7),
                        fontSize: 13,
                      ),
                      children: [
                        TextSpan(
                          text: 'Sign Up',
                          style: TextStyle(
                            color: primaryRed,
                            fontFamily:
                                'assets/fonts/Manrope/Manrope-Regular.ttf',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            decoration:
                                TextDecoration.underline, // underline added
                          ),
                          recognizer: TapGestureRecognizer()..onTap = _signUp,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconSocialButton extends StatelessWidget {
  final String asset;
  final VoidCallback onTap;

  const _IconSocialButton({required this.asset, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: 60,
          height: 60,
          child: Center(
            child: Image.asset(
              asset,
              width: 30,
              height: 30,
              fit: BoxFit.contain,
              errorBuilder:
                  (c, e, s) => const Icon(Icons.image_not_supported, size: 24),
            ),
          ),
        ),
      ),
    );
  }
}
