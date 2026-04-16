import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import 'MorningColor.dart';

class AppCustomLoader {
  static bool _isDialogShowing = false;

  /// Show loader
  static void show(BuildContext context) {
    if (_isDialogShowing) return; // prevent multiple dialogs
    _isDialogShowing = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LoadingAnimationWidget.inkDrop(
              color: MorningColor.red,
              size: 80,
            ),

          ],
        ),
      ),
    );
  }

  /// Hide loader
  static void dismiss(BuildContext context) {
    if (!_isDialogShowing) return;
    _isDialogShowing = false;
    Navigator.of(context, rootNavigator: true).maybePop();
  }
}