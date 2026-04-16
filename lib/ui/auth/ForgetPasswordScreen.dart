import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/forget_password/forgetpassword_event.dart';
import 'package:morningstar/bloc/forget_password/forgetpassword_state.dart';
import 'package:morningstar/ui/auth/OtpScreen.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';
import '../../bloc/forget_password/forgetpassword_bloc.dart';
import '../../bloc/resend_otp/resend_otp_block.dart';
import '../../bloc/verify_otp/verifyOtp_bloc.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/auth_repository.dart';
import '../../widget/AuthTextField.dart';

class Forgetpasswordscreen extends StatefulWidget {
  const Forgetpasswordscreen({super.key});

  @override
  State<Forgetpasswordscreen> createState() => _ForgetScreenState();
}

class _ForgetScreenState extends State<Forgetpasswordscreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();

    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    context.read<ForgetPasswordBloc>().add(
      ForgetPasswordRequested(email: _emailCtrl.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = Theme.of(context).colorScheme.primary;
    return Scaffold(
      backgroundColor: Colors.white,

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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                Image.asset(
                  "assets/images/pngs/help_center.png",
                  width: 45,
                  height: 45,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Forgot Password",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w400,

                    fontFamily: "assets/fonts/Manrope/Manrope-Bold.ttf",
                  ),
                ),

                const SizedBox(height: 10),
                const Text(
                  "Enter the One-Time Password (OTP) sent to\n"
                  "your registered email address now.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                    fontWeight: FontWeight.w300,
                    fontFamily: "assets/fonts/Manrope/Manrope-Regular.ttf",
                  ),
                ),

                const SizedBox(height: 35),

                const SizedBox(height: 6),
                EmailAuthTextField(
                  controller: _emailCtrl,
                  asset: 'assets/images/pngs/sms.png',
                ),
                const SizedBox(height: 30),
                Stack(
                  children: [
                    // Login Button with BlocConsumer
                    BlocConsumer<ForgetPasswordBloc, ForgetPasswordState>(
                      listener: (context, state) {
                        if (state is ForgetPasswordSuccess) {
                          context.showSnackBar(state.data.message,isSuccess: true);
                          AppLoader.dismiss();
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
                                  // 'user': state.user,
                                  'isFromSignUp': state.isFromSignUp,
                                  'email': state.email,
                                  'otp_code': state.data.otp,
                                },
                              ),
                            ),
                          );
                        }

                        if (state is ForgetPasswordLoading) {
                          AppLoader.show();
                          // show loader
                        }

                        if (state is ForgetPasswordFailure) {
                          context.showSnackBar(state.error, isSuccess: false);
                          AppLoader.dismiss();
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
                              "Conitnue",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
