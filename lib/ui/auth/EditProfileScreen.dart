import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../bloc/edit_profile/edit_profileEvent.dart';
import '../../bloc/edit_profile/edit_profile_Bloc.dart';
import '../../bloc/edit_profile/edit_ptofileState.dart';
import '../../bloc/user/get_userDetailEvent.dart';
import '../../bloc/user/get_userDetailState.dart';
import '../../bloc/user/get_userDetialBloc.dart';
import '../../models/requests/update_profile_request.dart';
import '../../utils/AppLoader.dart';
import '../../utils/extensions.dart';
import '../../utils/user_data_prefs.dart';
import '../../widget/AuthTextField.dart';
import '../../widget/UploadPreviewBox.dart';
import '../setting/SettingScreen.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _fullNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _licenseCtrl = TextEditingController();
  late final String? accountType;
  String? _profileImageUrl;
  File? _profileImageFile;
  List<String> _certificateUrls = [];
  List<File> _certificateFiles = [];

  void _completedProfile() async {
    FocusScope.of(context).unfocus();
    String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      fcmToken = null;
    }

    context.read<EditProfileBloc>().add(
      EditProfileEventRequested(
        UpdateProfileRequest(
          fullName: _fullNameCtrl.text,
          phone: _phoneCtrl.text,
          fcmToken: fcmToken,
          isNotification: true,
          licenseId: _licenseCtrl.text,
          profile: _profileImageFile,
          // Only send file if newly picked, else null
          certificates: _certificateFiles, // Only send picked files, not URLs
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    if (_profileImageUrl == null || _profileImageUrl!.isEmpty) {
      return Image.asset(
        "assets/images/pngs/user_edit.png",
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );
    }

    String imageUrl;

    if (accountType == "Google") {
      imageUrl = _profileImageUrl!; // Google se direct URL
    } else if (accountType == "Email") {
      imageUrl = "https://api-morningstar.logecs.com$_profileImageUrl";
    } else {
      return GestureDetector(
        onTap: () {
          final url = "https://api-morningstar.logecs.com$_profileImageUrl";
          UploadPreviewBox(imageUrl: url, onRemove: () {});
        },
        child: Image.asset(
          "assets/images/pngs/no_image_found.png",
          width: 48,
          height: 48,
          fit: BoxFit.cover,
        ),
      );
    }

    return Image.network(
      imageUrl,
      width: 48,
      height: 48,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          "assets/images/pngs/no_image_found.png",
          width: 48,
          height: 48,
          fit: BoxFit.cover,
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserDetailBloc>().add(FetchUserDetail());
      AppLoader.show();
    });
  }

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _licenseCtrl.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final primaryRed = Theme
        .of(context)
        .colorScheme
        .primary;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryRed,
        toolbarHeight: 10,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Color(0xFFE01818),
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      body:
      BlocListener<UserDetailBloc, UserDetailState>(
        listener: (context, state) async {
          if (state is UserDetailStateSuccess) {
            AppLoader.dismiss();

            final user = state.data.user;
            await UserPrefsHelper.setUserData(state.data);

            _fullNameCtrl.text = user.fullName;
            _emailCtrl.text = user.email;
            _phoneCtrl.text = user.phone ?? "";
            accountType = user.accountType;
            _profileImageUrl = user.picture ?? "";
            if (user.userMeta!.isNotEmpty) {
              final meta = user.userMeta?.first.meta;

              _licenseCtrl.text = meta?.licenseId!.toString() ?? "";
              if (meta?.certificates != null) {
                _certificateUrls =
                List<String>.from(meta!.certificates as Iterable<dynamic>);
              } else {
                _certificateUrls = [];
              }
            }
            _certificateFiles = [];
            setState(() {});
          }

          if (state is UserDetailStateFailure) {
            AppLoader.dismiss();
            context.showSnackBar(state.error);
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              /// HEADER
              Padding(
                padding: const EdgeInsets.fromLTRB(1, 2, 1, 6),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Image.asset(
                          "assets/images/pngs/btn_back.png",
                          width: 40,
                          height: 40,
                        ),
                      ),
                    ),
                    const Center(
                      child: Text(
                        "Edit Profile",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF182B4D),
                          fontFamily: "Manrope",
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              GestureDetector(
                onTap: () async {
                  final picker = ImagePicker();
                  showModalBottomSheet(
                    context: context,
                    builder:
                        (context) =>
                        SafeArea(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                leading: Icon(Icons.photo_camera),
                                title: Text('Camera'),
                                onTap: () async {
                                  Navigator.pop(context);
                                  final XFile? photo = await picker.pickImage(
                                    source: ImageSource.camera,
                                  );
                                  if (photo != null) {
                                    setState(() {
                                      _profileImageFile = File(photo.path);
                                      _profileImageUrl = null;
                                    });
                                  }
                                },
                              ),
                              ListTile(
                                leading: Icon(Icons.photo_library),
                                title: Text('Gallery'),
                                onTap: () async {
                                  Navigator.pop(context);
                                  final XFile? image = await picker.pickImage(
                                    source: ImageSource.gallery,
                                  );
                                  if (image != null) {
                                    setState(() {
                                      _profileImageFile = File(image.path);
                                      _profileImageUrl = null;
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                  );
                },
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: _buildProfileImage(),

                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Profile Picture",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              _label("Full Name*"),
              TextFormField(
                style: TextStyle(fontSize: 14.5),
                controller: _fullNameCtrl,
                decoration: InputDecoration(),
              ),

              const SizedBox(height: 18),

              /// EMAIL
              EmailAuthTextField(
                controller: _emailCtrl,
                readonly: true,
                label: "Email Address*",

                asset: 'assets/images/pngs/sms.png',
              ),

              const SizedBox(height: 18),

              /// PHONE
              _label("Phone Number (Optional)"),
              TextFormField(
                style: TextStyle(fontSize: 14.5),
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 18),
              _label("License ID*"),
              TextFormField(
                controller: _licenseCtrl,
                style: TextStyle(fontSize: 14.5),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 18),
              _label("Certification(s)"),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () async {
                  FilePickerResult? result = await FilePicker.platform
                      .pickFiles(
                    allowMultiple: true,
                    type: FileType.custom,
                    allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
                  );
                  if (result != null && result.files.isNotEmpty) {
                    setState(() {
                      _certificateFiles.addAll(
                        result.paths.whereType<String>().map((p) => File(p)),
                      );
                    });
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xFFFFF4F2),
                    border: Border.all(
                      color:
                      (_certificateFiles.isNotEmpty ||
                          _certificateUrls.isNotEmpty)
                          ? Colors.green
                          : Colors.red,
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        (_certificateFiles.isNotEmpty ||
                            _certificateUrls.isNotEmpty)
                            ? Icons.check_circle
                            : Icons.upload_file,
                        color:
                        (_certificateFiles.isNotEmpty ||
                            _certificateUrls.isNotEmpty)
                            ? Colors.green
                            : Colors.red,
                        size: 30,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        (_certificateFiles.isNotEmpty ||
                            _certificateUrls.isNotEmpty)
                            ? "Selected: ${_certificateFiles.length +
                            _certificateUrls.length} file(s)"
                            : "Upload Certificates",
                        style: const TextStyle(
                          fontSize: 16,
                          fontFamily: "Manrope",
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_certificateUrls.isNotEmpty ||
                  _certificateFiles.isNotEmpty) ...[
                const SizedBox(height: 12),
                Column(
                  children: [
                    ..._certificateUrls.map(
                          (url) =>
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.green, width: 1),
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 16,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  url.toLowerCase().endsWith(".pdf")
                                      ? Icons.picture_as_pdf
                                      : Icons.insert_drive_file,
                                  color:
                                  url.toLowerCase().endsWith(".pdf")
                                      ? Colors.red
                                      : Colors.blue,
                                  size: 32,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    url
                                        .split('/')
                                        .last,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.clear,
                                    color: Colors.grey,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _certificateUrls.remove(url);
                                    });
                                  },
                                  tooltip: 'Remove',
                                ),
                              ],
                            ),
                          ),
                    ),
                    ..._certificateFiles.map(
                          (file) =>
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.green, width: 1),
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 16,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  file.path.toLowerCase().endsWith(".pdf")
                                      ? Icons.picture_as_pdf
                                      : Icons.insert_drive_file,
                                  color:
                                  file.path.toLowerCase().endsWith(".pdf")
                                      ? Colors.red
                                      : Colors.blue,
                                  size: 32,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    file.path
                                        .split('/')
                                        .last,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.clear,
                                    color: Colors.grey,
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _certificateFiles.remove(file);
                                    });
                                  },
                                  tooltip: 'Remove',
                                ),
                              ],
                            ),
                          ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 40),
              BlocConsumer<EditProfileBloc, EditProfileState>(
                listener: (context, state) {
                  if (state is EditProfileLoading) {
                    AppLoader.show();
                  }

                  if (state is EditProfileSuccess) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.message,isSuccess: true);
                    Navigator.of(context).pop();
                  }

                  if (state is EditProfileFailure) {
                    context.showSnackBar(state.error);
                  }
                },
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryRed,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _completedProfile,
                      child: Text(
                        "Save",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          color: Colors.black.withOpacity(.75),
        ),
      ),
    );
  }
}
