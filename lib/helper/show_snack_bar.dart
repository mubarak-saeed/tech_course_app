import 'package:awesome_alert/awesome_alert.dart';
import 'package:flutter/material.dart';
import '/helper/constants.dart';

class CustomDialog {
  static void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: kPrimaryColor,
        content: Center(
          child: Text(message, style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        duration: Duration(seconds: 2),
      ),
    );
  }

  static void showAwesomeDialog(
    BuildContext context,
    String title,
    String description,
    String confirmText,
    VoidCallback confirmAction,
  ) {
    AwesomeAlert(context: context).showAlert(
      title: title,
      description: description,
      confirmText: confirmText,
      confirmAction: confirmAction,
    );
  }
}

void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: kPrimaryColor,
      content: Center(
        child: Text(message, style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      duration: Duration(seconds: 2),
    ),
  );
}
