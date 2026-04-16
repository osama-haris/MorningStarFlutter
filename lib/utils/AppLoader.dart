import 'package:flutter_easyloading/flutter_easyloading.dart';

class AppLoader {
  static void show({String? message}) {
    EasyLoading.show(
      status: message ?? "Please wait...",
      maskType: EasyLoadingMaskType.black,
    );
  }

  static void dismiss() {
    EasyLoading.dismiss();
  }

  static bool get isShow => EasyLoading.isShow;


}
