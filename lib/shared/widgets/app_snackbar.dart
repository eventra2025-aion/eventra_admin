import 'package:flutter/material.dart';

class AppSnackbar {

  static void show({

    required BuildContext context,

    required String message,

    Color backgroundColor =
        Colors.black87,
  }) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        content: Text(message),

        backgroundColor:
        backgroundColor,

        behavior:
        SnackBarBehavior.floating,

        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(
            14,
          ),
        ),
      ),
    );
  }
}