import 'dart:io';
import 'package:dio/dio.dart';

class UpdateProfileRequest {
  final String? fullName;
  final String? phone;
  final String? fcmToken;
  final bool? isNotification;
  final String? licenseId;
  final File? profile;
  final List<File>? certificates;

  UpdateProfileRequest({
    this.fullName,
    this.phone,
    this.fcmToken,
    this.isNotification,
    this.licenseId,
    this.profile,
    this.certificates,
  });

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      if (fullName != null) "full_name": fullName,
      if (phone != null) "phone": phone,
      if (fcmToken != null) "fcm_token": fcmToken,
      if (isNotification != null)
        "is_notification": isNotification.toString(), // backend expects text
      if (licenseId != null) "license_id": licenseId,

      if (profile != null)
        "profile": await MultipartFile.fromFile(
          profile!.path,
          filename: profile!.path.split('/').last,
        ),

      if (certificates != null && certificates!.isNotEmpty)
        "certificates": await Future.wait(certificates!.map((file) =>
            MultipartFile.fromFile(file.path, filename: file.path.split('/').last),
        )),
    });
  }
}
