import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/resend_otp/resend_otp_block.dart';
import 'package:morningstar/bloc/resend_otp/resend_otp_state.dart';
import 'package:morningstar/bloc/reset_password/reset_password_bloc.dart';
import 'package:morningstar/bloc/verify_otp/verifyOtp_state.dart';
import 'package:morningstar/routes/app_routes.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';

import '../../bloc/resend_otp/resend_otp_event.dart';
import '../../bloc/verify_otp/verifyOtp_bloc.dart';
import '../../bloc/verify_otp/verifyOtp_event.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/auth_repository.dart';
import 'ResetPasswordScreen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final String user;
  late final bool isFromSignUp;
  late final bool isFromLogin;
  late String email;
  late String otpFromSignUp;

  int _timerSeconds = 30;
  Timer? _timer;
  bool _canResend = false;

  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    _timer?.cancel();

    super.dispose();
  }

  void _resendOtp(BuildContext context, {bool autoResend = false}) {
    if (!autoResend && !_canResend) return;
    if (isFromSignUp) {
      context.read<ResendOtpBloc>().add(ResendOtpRequested(email: email));
    }
    _startOtpTimer();
  }

  void _startOtpTimer() {
    setState(() {
      _timerSeconds = 30;
      _canResend = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timerSeconds == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _timerSeconds--;
        });
      }
    });
  }

  void _submitOtp(BuildContext context, bool isFromSignUp) {
    context.read<VerifyOtpBloc>().add(
      VerifyOtpRequested(
        email: email,
        otp: _controllers.map((e) => e.text).join(),
        type: isFromSignUp ? "verifyEmail" : "resetPassword",
      ),
    );
  }

  bool isOtpValid() => _controllers.every((c) => c.text.trim().length == 1);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    email = args['email'] as String;
    otpFromSignUp = args['otp_code'] as String? ?? '';
    isFromSignUp = args['isFromSignUp'] ?? false;
    if (isFromSignUp) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _resendOtp(context, autoResend: true); // <--- **change only this line**
      });
    } else {
      _startOtpTimer();
    }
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
        child: Column(
          children: [
            const SizedBox(height: 40),
            Image.asset(
              'assets/images/pngs/otp_reveived.png',
              width: 60,
              height: 60,
              color: Colors.black87,
            ),

            const SizedBox(height: 20),
            const Text(
              'OTP Code',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.normal,
                fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter the One-Time Password (OTP) to confirm your password update request.',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black54,
                fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: 55,
                  child: TextField(
                    controller: _controllers[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    maxLength: 1,
                    decoration: const InputDecoration(
                      counterText: '',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.length == 1 && index < 5) {
                        FocusScope.of(context).nextFocus();
                      } else if (value.isEmpty && index > 0) {
                        FocusScope.of(context).previousFocus();
                      }
                    },
                  ),
                );
              }),
            ),
            const SizedBox(height: 30),

            Stack(
              children: [
                BlocConsumer<VerifyOtpBloc, VerifyOTPState>(
                  listener: (context, state) {
                    if (state is VerifyOTPSuccess) {
                      AppLoader.dismiss();
                      context.showSnackBar(state.user.message,isSuccess: true);
                      if (isFromSignUp) {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.login);
                        return;
                      } else {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder:
                                (_) => BlocProvider(
                                  create:
                                      (_) => ResetPasswordBloc(
                                        AuthRepository(ApiService()),
                                      ),
                                  child: ResetPasswordScreen(),
                                ),
                            settings: RouteSettings(
                              arguments: {'email': email},
                            ),
                          ),
                        );
                      }
                    }
                    if (state is VerifyOTPFailure) {
                      AppLoader.dismiss();
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.error)));
                    }

                    if (state is VerifyOTPLoading) {
                      AppLoader.show();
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
                        onPressed: () {
                          if (!isOtpValid()) {
                            context.showSnackBar(
                              "Please enter a valid 6-digit OTP code.",
                              isSuccess: false,
                            );
                            return;
                          }
                          _submitOtp(context, isFromSignUp);
                        },
                        child: const Text(
                          'Submit Code',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w300,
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
            const SizedBox(height: 20),
            Row(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Wait for 00:${_timerSeconds.toString().padLeft(2, '0')} secs',
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                      fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                BlocConsumer<ResendOtpBloc, ResendOtpState>(
                  listener: (context, state) {
                    if (state is ResendOtpSuccess) {
                      AppLoader.dismiss();
                      context.showSnackBar(state.data.message, isSuccess: true);
                      otpFromSignUp = state.data.otp;
                    }
                    if (state is ResendOtpLoading) {
                      AppLoader.show();
                    }
                    if (state is ResendOtpFailure) {
                      AppLoader.dismiss();
                      context.showSnackBar(state.error, isSuccess: false);
                    }
                  },
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: _canResend ? () => _resendOtp(context) : null,
                      child: Text(
                        'Send Again',
                        style: TextStyle(
                          color: _canResend ? Colors.red : Colors.grey,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'assets/fonts/Manrope/Manrope-Bold.ttf',
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Your OTP code is ${otpFromSignUp}',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,

                  fontFamily: 'assets/fonts/Manrope/Manrope-Regular.ttf',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
