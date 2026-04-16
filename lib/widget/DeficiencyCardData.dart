import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

class DeficiencyCardData {
  // Yeh sare fields ek deficiency card k
  final TextEditingController componentAreaCtrl;
  final TextEditingController descriptionCtrl;
  final TextEditingController severityLevelCtrl;
  bool isCorrectedOnSite;
  XFile? photo;

  DeficiencyCardData({
    String componentArea = "",
    String description = "",
    String severityLevel = "",
    this.isCorrectedOnSite = false,
    this.photo,
  })  : componentAreaCtrl = TextEditingController(text: componentArea),
        descriptionCtrl = TextEditingController(text: description),
        severityLevelCtrl = TextEditingController(text: severityLevel);

  void dispose() {
    componentAreaCtrl.dispose();
    descriptionCtrl.dispose();
    severityLevelCtrl.dispose();
  }
}