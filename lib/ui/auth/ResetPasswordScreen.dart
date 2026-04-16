import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/reset_password/reset_password_bloc.dart';
import 'package:morningstar/bloc/reset_password/reset_password_state.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';

import '../../bloc/login/login_bloc.dart';
import '../../bloc/reset_password/reset_password_event.dart';
import '../../bloc/socialLogin/SocialLoginBloc.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/auth_repository.dart';
import '../../widget/AuthTextField.dart';
import 'LoginScreen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passCtrl = TextEditingController();
  final TextEditingController _confirmPassCtrl = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late String email;
  bool isPasswordUpdated = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    email = args['email'] as String;
  }

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    context.read<ResetPasswordBloc>().add(
      ResetPasswordRequested(
        email: email,
        newPassword: _passCtrl.text.trim(),
        confirmPassword: _confirmPassCtrl.text.trim(),
      ),
    );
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
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: isPasswordUpdated ? _successView() : _resetForm(primaryRed),
      ),
    );
  }

  // ----------------- OLD FORM VIEW -----------------
  Widget _resetForm(Color primaryRed) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Text(
            'Reset Your Password',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.normal,
              fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Enter your email address below to securely reset your account password.',
            style: TextStyle(
              fontSize: 18,
              color: Colors.black54,
              fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),

          PasswordAuthTextField(
            controller: _passCtrl,
            lockAsset: 'assets/images/pngs/lock.png',
            eyeAsset: 'assets/images/pngs/eye_open.png',
            eyeOffAsset: 'assets/images/pngs/eye_slash.png',
            minLength: 6,
          ),

          const SizedBox(height: 10),

          PasswordAuthTextField(
            controller: _confirmPassCtrl,
            label: 'Confirm Password*',
            lockAsset: 'assets/images/pngs/lock.png',
            eyeAsset: 'assets/images/pngs/eye_open.png',
            eyeOffAsset: 'assets/images/pngs/eye_slash.png',
            minLength: 6,
          ),

          const SizedBox(height: 30),

          Stack(
            children: [
              BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
                listener: (context, state) {
                  if (state is ResetPasswordSuccess) {
                    context.showSnackBar(state.user.message,isSuccess: true);
                    AppLoader.dismiss();
                    setState(() {
                      isPasswordUpdated = true; // Success par view switch
                    });
                  }

                  if (state is ResetPasswordLoading) {
                    AppLoader.show();
                  }

                  if (state is ResetPasswordFailure) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.error, isSuccess: false);
                  }
                },
                builder: (context, state) {
                  return SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryRed,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _submit,
                      child: const Text(
                        'Update Password',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          fontFamily:
                              'assets/fonts/Manrope/Manrope-Regular.ttf',
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _successView() {
    final Color primaryRed = Theme.of(context).colorScheme.primary;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Password Reset",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "Your password has been reset. You can now sign in to your account.",
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
              fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryRed,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                context.navigation('/login', popBackStack: false);

                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder:
                        (_) => MultiBlocProvider(
                          providers: [
                            BlocProvider<LoginBloc>(
                              create:
                                  (_) =>
                                      LoginBloc(AuthRepository(ApiService())),
                            ),
                            BlocProvider<SocialLoginBloc>(
                              create:
                                  (_) => SocialLoginBloc(
                                    AuthRepository(ApiService()),
                                  ),
                            ),
                          ],
                          child: LoginScreen(),
                        ),
                  ),
                );
              },
              child: const Text(
                'Back to Login',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
