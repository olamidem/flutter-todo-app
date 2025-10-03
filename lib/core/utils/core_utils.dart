import 'package:flutter/material.dart';

class CoreUtils {
  const CoreUtils._();
  static void showSnackBar({
    required BuildContext context,
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          // !! account-exists-with-different-credential
          // !! There is already an account that exists with that phone number
        ),
      ),
    );
  }
}
