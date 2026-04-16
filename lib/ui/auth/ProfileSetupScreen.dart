import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:morningstar/bloc/profile_setup/profile_setup_bloc.dart';
import 'package:morningstar/bloc/profile_setup/profile_setup_state.dart';
import 'package:morningstar/utils/AppLoader.dart';
import 'package:morningstar/utils/extensions.dart';
import 'package:morningstar/widget/showSuccessDialog.dart';

import '../../bloc/profile_setup/profile_setup_event.dart';
import '../../models/requests/update_profile_request.dart';
import '../../utils/user_data_prefs.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final TextEditingController licenseController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _profileImageUrl;

  // If picked locally, profile image file:
  File? _profileImageFile;

  File? profileImageFile;
  List<File> certificateFiles = [];

  void _completedProfile() async {
    FocusScope.of(context).unfocus();

    print('profileImageFile : $profileImageFile');
    print('certificateFiles : $certificateFiles');

    if (licenseController.text.isEmpty) {
      context.showSnackBar("License ID is required.");
      return;
    }
    if (_profileImageFile == null) {
      context.showSnackBar("Please upload a profile picture.");
      return;
    }


    String? fcmToken;
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      fcmToken = null;
    }

    context.read<ProfileSetupBloc>().add(
      ProfileSetupRequested(
        UpdateProfileRequest(
          fullName: null,
          phone: null,
          fcmToken: fcmToken,
          isNotification: true,
          licenseId: licenseController.text,
          profile: _profileImageFile,
          certificates: certificateFiles,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _checkToken();
  }

  Future<void> _checkToken() async {
    final token = await UserPrefsHelper.getAuthToken();
    print("INIT TOKEN => $token");
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryRed = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: Colors.white,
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Setup Your Profile",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Set up your profile. Upload a photo, License ID, and certifications to complete your journey.",
                style: TextStyle(fontSize: 16, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Profile Picture
              GestureDetector(
                onTap: () async {
                  final picker = ImagePicker();
                  showModalBottomSheet(
                    context: context,
                    builder:
                        (context) => SafeArea(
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
                      child:
                      _profileImageFile != null
                          ? Image.file(
                        _profileImageFile!,
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                      )
                          : (_profileImageUrl != null
                          ? Image.network(
                        _profileImageUrl!,
                        height: 100,
                        width: 100,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (_, __, ___) => _defaultProfile(),
                      )
                          : _defaultProfile()),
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

              // License ID
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "License ID*",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: licenseController,
                decoration: InputDecoration(
                  hintText: "Enter License ID",
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset(
                      "assets/images/pngs/user_square.png",
                      height: 14,
                      width: 14,
                      fit: BoxFit.cover,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Certification Files (MULTIPLE)
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Certification(s)",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 8),

              GestureDetector(
                onTap: () async {
                  FilePickerResult? result = await FilePicker.platform.pickFiles(
                    allowMultiple: true,
                    type: FileType.custom,
                    allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
                  );
                  if (result != null && result.files.isNotEmpty) {
                    setState(() {
                      certificateFiles = result.paths
                          .whereType<String>()
                          .map((path) => File(path))
                          .toList();
                    });
                  }
                },
                child: DottedBorder(
                  color: certificateFiles.isNotEmpty ? Colors.green : Colors.red,
                  strokeWidth: 1.5,
                  dashPattern: const [6, 4],
                  borderType: BorderType.RRect,
                  radius: const Radius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    color: const Color(0xFFFFF4F2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          certificateFiles.isNotEmpty
                              ? Icons.check_circle
                              : Icons.upload_file,
                          color: certificateFiles.isNotEmpty
                              ? Colors.green
                              : Colors.red,
                          size: 30,
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Text(
                            certificateFiles.isNotEmpty
                                ? "Selected: ${certificateFiles.length} file(s)"
                                : "Upload Certificates",
                            style: const TextStyle(
                              fontSize: 16,
                              fontFamily: "Manrope",
                              fontWeight: FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Preview All Certificates
              if (certificateFiles.isNotEmpty) ...[
                const SizedBox(height: 12),
                Column(
                  children: certificateFiles.map((file) => Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green, width: 1),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    child: Row(
                      children: [
                        // File type icon or image preview
                        if (file.path.toLowerCase().endsWith(".pdf"))
                          const Icon(Icons.picture_as_pdf, color: Colors.red, size: 32)
                        else if (file.path.toLowerCase().endsWith(".jpg") ||
                            file.path.toLowerCase().endsWith(".jpeg") ||
                            file.path.toLowerCase().endsWith(".png"))
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.file(
                              file,
                              height: 32,
                              width: 32,
                              fit: BoxFit.cover,
                            ),
                          )
                        else
                          const Icon(Icons.insert_drive_file, color: Colors.blue, size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            getShortFileName(file),
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w500),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
                          onPressed: () {
                            setState(() {
                              certificateFiles.remove(file);
                            });
                          },
                          tooltip: 'Remove',
                        ),
                      ],
                    ),
                  )).toList(),
                ),
              ],

              const SizedBox(height: 40),

              // Complete Profile Button
              BlocConsumer<ProfileSetupBloc, ProfileSetupState>(
                listener: (context, state) {
                  if (state is ProfileSetupSuccess) {
                    AppLoader.dismiss();
                    showSuccessDialog(context,state.message);
                    // context.showSnackBar(state.message);
                  }
                  if (state is ProfileSetupFailure) {
                    AppLoader.dismiss();
                    context.showSnackBar(state.error);
                  }
                  if (state is ProfileSetupLoading) {
                    AppLoader.show();
                  }
                },
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD33A2C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        _completedProfile();
                      },
                      child: const Text(
                        "Complete Profile",
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: "Manrope",
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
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
  Widget _defaultProfile() {
    return Image.asset(
      "assets/images/pngs/user_pic.png",
      height: 100,
      width: 100,
      fit: BoxFit.cover,
    );
  }
  /// File ka short name return karein
  String getShortFileName(File file) {
    final filename = file.path.split('/').last;
    return filename.length > 24 ? filename.substring(0, 20) + '...' : filename;
  }
}