import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/sign_up/signUp_bloc.dart';
import 'package:morningstar/bloc/sign_up/signUp_state.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';
import '../../bloc/resend_otp/resend_otp_block.dart';
import '../../bloc/sign_up/signUp_event.dart';
import '../../bloc/verify_otp/verifyOtp_bloc.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/auth_repository.dart';
import '../../utils/Password_Validation_Helper.dart';
import '../../widget/AuthTextField.dart';
import 'OtpScreen.dart'; // EmailAuthTextField & PasswordAuthTextField available

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _phoneCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _createAccount() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      fcmToken = null;
    }

    context.read<SignupBloc>().add(
      SignUpRequested(
        full_name: _fullNameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        password: _passCtrl.text,
        fcm_token: fcmToken,
      ),
    );
  }

  void _goToSignIn() {
    Navigator.pop(context);
  }

  void _google() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('feature is not available for signup')),
    );
  }

  void _apple() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(' this feature not for android  ')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryRed,
        elevation: 0,
        centerTitle: true,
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
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Heading block like the screenshot (big title + subheading)
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'Create an Account',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w400,
                              color: Colors.black.withValues(alpha: .87),
                              fontFamily:
                                  'assets/fonts/Manrope/Manrope-Bold.ttf',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Join us today by providing your details and\nstart your amazing journey now.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                              color: Colors.black.withOpacity(.87),
                              fontFamily:
                                  'assets/fonts/Manrope/Manrope-Regular.ttf',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Full Name
                    Text(
                      'Full Name*',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: Colors.black.withOpacity(.75),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _fullNameCtrl,
                      keyboardType: TextInputType.name,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Full name required';
                        }
                        return null;
                      },
                      style: const TextStyle(fontSize: 14.5),
                      decoration: InputDecoration(
                        hint: const Text(
                          'Enter your full name',
                          style: TextStyle(color: Colors.black45, fontSize: 12),
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 6),
                          child: Image.asset(
                            'assets/images/pngs/user_icon.png',
                            width: 22,
                            height: 22,
                            color: primaryRed,
                            errorBuilder:
                                (c, e, s) => Icon(
                                  Icons.person_outline,
                                  color: primaryRed,
                                  size: 22,
                                ),
                          ),
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minHeight: 0,
                          minWidth: 0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Photo Placeholder box (grey square)
                    Container(
                      width: double.infinity,
                      height: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFFECECEC),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Photo Placeholder',
                        style: TextStyle(
                          color: Colors.black.withOpacity(.45),
                          fontFamily:
                              'assets/fonts/Manrope/Manrope-Regular.ttf',
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Email Address (specialized widget with asset icon)
                    EmailAuthTextField(
                      controller: _emailCtrl,
                      label: 'Email Address*',
                      asset: 'assets/images/pngs/sms.png',
                    ),
                    const SizedBox(height: 18),

                    // Phone Number (Optional)
                    Text(
                      'Phone Number (Optional)',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: Colors.black.withOpacity(.75),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _phoneCtrl,
                      keyboardType: TextInputType.phone,
                      validator: (v) {
                        // optional: no error for empty
                        if (v == null || v.trim().isEmpty) return null;
                        if (v.trim().length < 7) return 'Invalid phone';
                        return null;
                      },
                      style: const TextStyle(fontSize: 14.5),
                      decoration: InputDecoration(
                        hint: const Text(
                          'Enter your phone number (e.g., +1234567890)',
                          style: TextStyle(color: Colors.black45, fontSize: 12),
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 6),
                          child: Image.asset(
                            'assets/images/pngs/phone_icon.png',
                            width: 22,
                            height: 22,
                            color: primaryRed,
                            errorBuilder:
                                (c, e, s) => Icon(
                                  Icons.phone_outlined,
                                  color: primaryRed,
                                  size: 22,
                                ),
                          ),
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minHeight: 0,
                          minWidth: 0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Password
                    PasswordAuthTextField(
                      controller: _passCtrl,
                      label: 'Password*',
                      lockAsset: 'assets/images/pngs/lock.png',
                      eyeAsset: 'assets/images/pngs/eye_open.png',
                      eyeOffAsset: 'assets/images/pngs/eye_slash.png',
                      validator: validateStrongPassword,

                      minLength: 6,
                    ),
                    const SizedBox(height: 18),

                    const SizedBox(height: 22),

                    // Or Continue With divider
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
                                'assets/fonts/Manrope/Manrope-Medium.ttf',
                            color: Colors.black.withOpacity(.55),
                            fontWeight: FontWeight.w500,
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
                    const SizedBox(height: 18),

                    Stack(
                      children: [
                        BlocConsumer<SignupBloc, SignupState>(
                          listener: (context, state) {
                            if (state is SignUpSuccess) {
                              AppLoader.dismiss();
                              final msg =
                                  state.authResponse.message ?? "Signup done!";
                              context.showSnackBar(msg,isSuccess: true);
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder:
                                      (_) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider<VerifyOtpBloc>(
                                            create:
                                                (_) => VerifyOtpBloc(
                                                  AuthRepository(ApiService()),
                                                ),
                                          ),
                                          BlocProvider<ResendOtpBloc>(
                                            create:
                                                (_) => ResendOtpBloc(
                                                  AuthRepository(ApiService()),
                                                ),
                                          ),
                                        ],
                                        child: OtpScreen(),
                                      ),
                                  settings: RouteSettings(
                                    arguments: {
                                      'isFromSignUp': state.isFromSignUp,
                                      'email': state.authResponse.data?.email,
                                      'otp_code':
                                          state.authResponse.data?.otp_code,
                                    },
                                  ),
                                ),
                              );
                            }

                            if (state is SignUpLoading) {
                              AppLoader.show();
                            }

                            if (state is SignUpFailure) {
                              AppLoader.dismiss();
                              context.showSnackBar(state.error);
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
                                onPressed: _createAccount,
                                child: Text(
                                  "Register",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _IconSocialButton(
                          asset: 'assets/images/pngs/google_icon.png',
                          onTap: _google,
                        ),
                        const SizedBox(width: 16),
                        _IconSocialButton(
                          asset: 'assets/images/pngs/apple_icon.png',
                          onTap: _apple,
                        ),
                      ],
                    ),
                    const SizedBox(height: 26),

                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: "Already Have An Account? ",
                          style: TextStyle(
                            color: const Color(0xFF0F2646),
                            // dark text like screenshot
                            fontSize: 13,
                            fontFamily:
                                'assets/fonts/Manrope/Manrope-Regular.ttf',
                          ),
                          children: [
                            TextSpan(
                              text: 'Sign In',
                              style: TextStyle(
                                color: primaryRed,
                                fontFamily:
                                    'assets/fonts/Manrope/Manrope-Regular.ttf',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer:
                                  TapGestureRecognizer()..onTap = _goToSignIn,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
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
