import 'package:flutter/material.dart';
import 'package:morningstar/utils/user_data_prefs.dart';

/// Shows a logout dialog with customizable actions
void showLogoutDialog(
    BuildContext context, {
      VoidCallback? onConfirm,
      VoidCallback? onCancel,
    }) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        title:  Text(
          "Logout",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        content:  Text(
          "Would you like to logout?",
          style: TextStyle(fontSize: 14),
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {

                    Navigator.pop(context); // Close dialog
                    if (onCancel != null) onCancel();
                  },
                  child: const Text("Cancel"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Close dialog
                    if (onConfirm != null) {
                      onConfirm();
                    }
                  },
                  child:  Text("Confirm"),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}

/// Example logout function
void logout(BuildContext context) async {
  await UserPrefsHelper.clearAuthToken();
  await UserPrefsHelper.clearAuthData();
  Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
}
