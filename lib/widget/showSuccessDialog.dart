import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/login/login_bloc.dart';
import 'package:morningstar/bloc/socialLogin/SocialLoginBloc.dart';
import 'package:morningstar/ui/auth/LoginScreen.dart';
import 'package:morningstar/ui/home/HomeScreen.dart';
import 'package:morningstar/ui/inspection/InspectionDetailScreen.dart';

import '../bloc/verify_otp/verifyOtp_bloc.dart';
import '../network_config/dio/api_service.dart';
import '../network_config/repositories/auth_repository.dart';

Future<void> showSuccessDialog(
  BuildContext context,
    String message,
   {
  VoidCallback? onProceed,
}) {
  final Color primaryRed = const Color(0xFFE01818);

  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        backgroundColor: Colors.white,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 60, 18, 12),
              // decreased bottom padding from 28 → 12
              child: SizedBox(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Account Created",
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF232D3E),
                        fontFamily: 'Manrope',
                      ),
                    ),
                    Text(
                      "${message}\nPlease login to continue.",
                      style: const TextStyle(
                        color: Color(0xFF232D3E),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Manrope',
                        height: 1.42,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryRed,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder:
                                        (_) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider<LoginBloc>(
                                          create:
                                              (_) => LoginBloc(
                                            AuthRepository(
                                              ApiService(),
                                            ),
                                          ),
                                        ),
                                        BlocProvider<SocialLoginBloc>(
                                          create:
                                              (_) => SocialLoginBloc(
                                            AuthRepository(
                                              ApiService(),
                                            ),
                                          ),
                                        ),
                                      ],
                                      child: LoginScreen(),
                                    ),

                                  ),
                                );






                                // Navigator.of(context).pushReplacement(
                                //   MaterialPageRoute(
                                //     builder: (_) => LoginScreen(),
                                //   ),
                                // );
                              },
                              child: const Text(
                                "Done",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Manrope',
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // << No extra SizedBox here, to keep after-button margin tight >>
                  ],
                ),
              ),
            ),
            // Top round icon
            Positioned(
              top: -34,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  height: 68,
                  width: 68,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(
                      'assets/images/pngs/success.png',
                      width: 34,
                      height: 34,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

Future<void> showCommonSuccessDialog(
  BuildContext context, {
  required String title,
  required String message,
  String buttonText = "Done",
  VoidCallback? onButtonPressed,
  String iconAsset = 'assets/images/pngs/success.png',
}) {
  final Color primaryRed = const Color(0xFFE01818);

  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        backgroundColor: Colors.white,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 60, 18, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF232D3E),
                      fontFamily: 'Manrope',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    message,
                    style: const TextStyle(
                      color: Color(0xFF232D3E),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Manrope',
                      height: 1.42,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 40,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryRed,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        if (onButtonPressed != null) {
                          onButtonPressed();
                        }
                      },
                      child: Text(
                        buttonText,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Manrope',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 🔝 Top icon
            Positioned(
              top: -34,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  height: 68,
                  width: 68,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(iconAsset, width: 34, height: 34),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
