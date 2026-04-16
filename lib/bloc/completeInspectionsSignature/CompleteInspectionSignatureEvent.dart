import 'package:equatable/equatable.dart';
import '../../network_config/dio/dio.dart';

abstract class CompleteInspectionSignatureEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CompleteInspectionSignRequest extends CompleteInspectionSignatureEvent {
  final String propertyId;
  final String? adminSignaturePath;
  final String? ownserSignaturePath;
  CompleteInspectionSignRequest({
    required this.propertyId,
    this.adminSignaturePath,
    this.ownserSignaturePath,
  });

  Future<FormData> toFormData() async {
    final map = {
      "inspection_id": propertyId
    };

    final formData = FormData.fromMap(map);

    // ---- IMAGES ----
    if (adminSignaturePath != null) {
      formData.files.add(
        MapEntry(
          "admin_digital_signature",
          await MultipartFile.fromFile(
            adminSignaturePath!,
            filename: adminSignaturePath!.split('/').last,
          ),
        ),
      );
    }
    if (ownserSignaturePath != null) {
      formData.files.add(
        MapEntry(
          "owner_digital_signature",
          await MultipartFile.fromFile(
            ownserSignaturePath!,
            filename: ownserSignaturePath!.split('/').last,
          ),
        ),
      );
    }
    return formData;
  }
}