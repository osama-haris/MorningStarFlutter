import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/change_password/change_password_bloc.dart';
import 'package:morningstar/ui/home/HomeScreen.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';

import '../../bloc/change_password/change_password_event.dart';
import '../../bloc/change_password/change_password_state.dart';
import '../../utils/Password_Validation_Helper.dart';
import '../../widget/AuthTextField.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _oldPassCtrl = TextEditingController();
  final TextEditingController _newPassCtrl = TextEditingController();
  final TextEditingController _confirmPassCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryRed,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 8,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Color(0xFFE01818),
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Heading and back button with centered title
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 22, 1, 6),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Image.asset(
                          "assets/images/pngs/btn_back.png",
                          width: 35,
                          height: 35,
                        ),
                      ),
                    ),
                    const Center(
                      child: Text(
                        "Change Password",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                          fontFamily: "Manrope",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      PasswordAuthTextField(
                        lockAsset: 'assets/images/pngs/lock.png',
                        eyeAsset: 'assets/images/pngs/eye_open.png',
                        eyeOffAsset: 'assets/images/pngs/eye_slash.png',
                        minLength: 6,
                        label: 'Old Password*',
                        controller: _oldPassCtrl,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Old Password must required';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),
                    PasswordAuthTextField(
                      controller: _newPassCtrl,
                      label: 'New Password*',
                      lockAsset: 'assets/images/pngs/lock.png',
                      eyeAsset: 'assets/images/pngs/eye_open.png',
                      eyeOffAsset: 'assets/images/pngs/eye_slash.png',
                      minLength: 8,
                      validator: validateStrongPassword,
                    ),
                      const SizedBox(height: 20),
                PasswordAuthTextField(
                  controller: _confirmPassCtrl,
                  label: 'Confirm Password*',
                  lockAsset: 'assets/images/pngs/lock.png',
                  eyeAsset: 'assets/images/pngs/eye_open.png',
                  eyeOffAsset: 'assets/images/pngs/eye_slash.png',
                  minLength: 8,
                  validator: (v) {
                    final strongCheck = validateStrongPassword(v);
                    if (strongCheck != null) return strongCheck;

                    if (v != _newPassCtrl.text.trim()) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child:
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: BlocConsumer<ChangePasswordBloc, ChangePasswordState>(
                    listener: (context, state) {
                      if (state is ChangePasswordSuccess) {
                        AppLoader.dismiss();
                        context.showSnackBar(state.message,isSuccess: true);
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => HomeScreen(),
                          ),
                        );
                      }

                      if (state is ChangePasswordFailure) {
                        AppLoader.dismiss();
                        context.showSnackBar(state.error);
                      }
                      if (state is ChangePasswordLoading) {
                        AppLoader.show();

                      }

                    },
                    builder: (context, state) {
                      return SizedBox(
                        height: 50,
                        child: ElevatedButton(

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD43127),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            final oldPass = _oldPassCtrl.text.trim();
                            final newPass = _newPassCtrl.text.trim();
                            final confirmPass = _confirmPassCtrl.text.trim();

                            if (oldPass.isEmpty || newPass.isEmpty || confirmPass.isEmpty) {
                              context.showSnackBar('All fields are required');
                              return;
                            }
                            if (newPass != confirmPass) {
                              context.showSnackBar('New & Confirm password do not match');
                              return;
                            }

                            final passwordError = validateStrongPassword(newPass);
                            if (passwordError != null) {
                              context.showSnackBar(passwordError);
                              return;
                            }

                            // ✅ ALL GOOD → HIT API
                            context.read<ChangePasswordBloc>().add(
                              ChangePasswordEventRequested(
                                old_password: oldPass,
                                new_password: newPass,
                              ),
                            );
                          },

                          child: const Text(
                            "Change Password",
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: "Manrope",
                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
