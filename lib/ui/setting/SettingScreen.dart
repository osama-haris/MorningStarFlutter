import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/logout/logout_bloc.dart';
import 'package:morningstar/bloc/logout/logout_event.dart';
import 'package:morningstar/bloc/logout/logout_state.dart';
import 'package:morningstar/bloc/subscription/activesubscription/activeSubscriptionBloc.dart';
import 'package:morningstar/network_config/repositories/main_repository.dart';
import 'package:morningstar/ui/Subscription/ActiveSubscriptionScreen.dart';
import 'package:morningstar/ui/auth/EditProfileScreen.dart';
import 'package:morningstar/ui/auth/ProfileSetupScreen.dart';
import 'package:morningstar/ui/auth/SignUpScreen.dart';
import 'package:morningstar/ui/setting/ChangePasswordScreen.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';

import '../../bloc/edit_profile/edit_profile_Bloc.dart';
import '../../bloc/user/get_userDetailEvent.dart';
import '../../bloc/user/get_userDetialBloc.dart';
import '../../network_config/dio/api_service.dart';
import '../../network_config/repositories/auth_repository.dart';
import '../../routes/app_routes.dart';
import '../../utils/_showLogoutDialog.dart';
import '../../utils/user_data_prefs.dart';
import '../../widget/showConfirmLogoutDialog.dart';
import '../home/NotificationScreen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String fullName = "";
  String? profileImage;
  String email = "";
  String licenseNumber = "";
  String? accountType;
  String fcmToken = "";

  void _loadUser() async {
    final authData = await UserPrefsHelper.getAuthData();
    if (authData != null && mounted) {
      setState(() {
        fullName = authData.data?.fullName ?? "";
        profileImage = authData.data?.picture ?? "";
        accountType = authData.data?.accountType ?? "";
        licenseNumber =
            (authData.data?.userMeta?.isNotEmpty == true
                ? authData.data?.userMeta?.first.meta?.licenseId
                : "")!;
      });
    }
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadUser();
  }

  @override
  void initState() {
    super.initState();

    UserPrefsHelper.getAuthData().then((authData) {
      if (authData != null && mounted) {
        setState(() {
          fullName = authData.data?.fullName ?? "";
          profileImage = authData.data?.picture ?? "";
          email = authData.data?.email ?? "";
          // Check for userMeta length first!
          licenseNumber =
              (authData.data?.userMeta?.isNotEmpty == true
                  ? authData.data?.userMeta?.first.meta?.licenseId
                  : "")!;
        });
      }
    });
  }

  Future<void> logout() async {
    try {
      fcmToken = (await FirebaseMessaging.instance.getToken())!;
    } catch (e) {
      fcmToken = "";
    }
    context.read<LogoutBloc>().add(LogoutRequested(fcm_token: fcmToken ?? ""));
  }

  @override
  void setState(VoidCallback fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  Widget _buildProfileImage() {
    if (profileImage == null || profileImage!.isEmpty) {
      return Image.asset(
        "assets/images/pngs/user_pic.png",
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );
    }

    String imageUrl;

    if (accountType == "Google") {
      imageUrl = profileImage!; // Google se direct URL
    } else if (accountType == "Email") {
      imageUrl = "https://api-morningstar.logecs.com$profileImage";
    } else {
      return Image.asset(
        "assets/images/pngs/user_pic.png",
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );
    }

    return Image.network(
      imageUrl,
      width: 48,
      height: 48,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          "assets/images/pngs/user_pic.png",
          width: 48,
          height: 48,
          fit: BoxFit.cover,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = const Color(0xFFE01818);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F7),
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
      body: Stack(
        children: [
          Positioned(
            top: 40,
            right: 24,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Image.asset(
                  "assets/images/pngs/notification_icon.png",
                  width: 32,
                  height: 32,
                ),
                // Badge: move to top and decrease size
                Positioned(
                  top: -2,
                  right: 5,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const NotificationScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: primaryRed,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          "3",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                            fontFamily: "Manrope",
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ), // Main content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 28, vertical: 6),
                child: Text(
                  "Settings",
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF182B4D),
                    fontFamily: "Manrope",
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  children: [
                    // Profile card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 13,
                        horizontal: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.21),
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: _buildProfileImage(),

                          ),
                          const SizedBox(width: 13),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                fullName!,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Manrope',
                                  fontSize: 17.2,
                                  color: Color(0xFF182B4D),
                                ),
                              ),
                              SizedBox(height: 1.5),
                              Text(
                                email,
                                style: TextStyle(
                                  fontWeight: FontWeight.w300,
                                  fontFamily: 'Manrope',
                                  color: Colors.black,
                                  fontSize: 13.7,
                                ),
                              ),
                              SizedBox(height: 1.5),
                              Text(
                                "License #$licenseNumber",
                                style: TextStyle(
                                  fontWeight: FontWeight.w300,
                                  fontFamily: 'Manrope',
                                  color: Colors.black,
                                  fontSize: 13.5,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Options Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.21),
                          width: 1.05,
                        ),
                      ),
                      child: Column(
                        children: [
                          _SettingTile(
                            asset: "assets/images/pngs/user_edit.png",
                            text: "Edit Profile",
                            onTap: () {
                              // editProfile();
                              Navigator.pushNamed(
                                context,
                                AppRoutes.profile_edit,
                              );
                            },
                          ),
                          Divider(
                            height: 1,
                            thickness: 0.9,
                            color: Colors.grey.shade300,
                          ),

                          _SettingTile(
                            asset: "assets/images/pngs/lock_password.png",
                            text: "Change Password",
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.change_password,
                              );
                            },
                          ),
                          Divider(
                            height: 1,
                            thickness: 0.9,
                            color: Colors.grey.shade300,
                          ),

                          BlocConsumer<LogoutBloc, LogoutState>(
                            listener: (context, state) async {
                              if (state is LogoutSuccess) {
                                AppLoader.dismiss();
                                context.showSnackBar(state.message,isSuccess: true);
                                await UserPrefsHelper.clearAuthToken();
                                await UserPrefsHelper.clearAuthData();
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppRoutes.login,
                                  (route) => false,
                                );
                              }
                              if (state is LogoutLoading) {
                                AppLoader.show();
                                // Optionally show a loading indicator
                              } else if (state is LogoutFailure) {
                                AppLoader.dismiss();
                                context.showSnackBar(state.error);
                              }
                            },
                            builder: (context, state) {
                              return _SettingTile(
                                asset: "assets/images/pngs/logout.png",
                                text: "Sign Out",
                                onTap: () {
                                  showConfirmLogoutDialog(
                                    context,
                                    onProceed: () {
                                      logout();
                                    },
                                  );
                                },
                              );
                            },
                          ),
                          Divider(
                            height: 1,
                            thickness: 0.9,
                            color: Colors.grey.shade300,
                          ),

                          _SettingTile(
                            asset: "assets/images/pngs/subscription_img.png",
                            text: "My Subscriptions",
                            textColor: Color(0xFFE01818),
                            iconColor: Color(0xFFE01818),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.my_active_subscriptions,
                              );
                            },
                          ),

                          Divider(
                            height: 1,
                            thickness: 0.9,
                            color: Colors.grey.shade300,
                          ),
                          _SettingTile(
                            asset: "assets/images/pngs/trash.png",
                            text: "Delete Account",
                            textColor: Color(0xFFE01818),
                            iconColor: Color(0xFFE01818),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final String asset;
  final String text;
  final Color? textColor;
  final Color? iconColor;
  final VoidCallback onTap;

  const _SettingTile({
    required this.asset,
    required this.text,
    this.textColor,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          leading: Image.asset(
            asset,
            width: 26,
            height: 26,
            color: iconColor ?? const Color(0xFF111A2B),
          ),
          title: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: textColor ?? const Color(0xFF111A2B),
            ),
          ),
          horizontalTitleGap: 7,
          minVerticalPadding: 2,
          minLeadingWidth: 0,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 2,
          ),
        ),
      ],
    );
  }
}
