import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:flutter/material.dart';

class SuccessToast {
  static void show(BuildContext context, String message) {
    DelightToastBar(
      builder: (context) {
        return ToastCard(
          leading: const Icon(
            Icons.check,
            size: 32,
            color: Colors.green,
          ),
          title: Text(
            message,
            style: const TextStyle(
              color: Color.fromARGB(255, 0, 0, 0),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        );
      },
      position: DelightSnackbarPosition.top,
      autoDismiss: true,
      snackbarDuration: Durations.extralong4,
    ).show(context);
  }
}
