import 'package:flutter/material.dart';

class AppBottomSheet {

  static void show({

    required BuildContext context,

    required Widget child,
  }) {

    showModalBottomSheet(

      context: context,

      isScrollControlled: true,

      backgroundColor:
      Colors.transparent,

      builder: (context) {

        return Container(

          padding:
          const EdgeInsets.all(24),

          decoration: const BoxDecoration(

            color: Colors.white,

            borderRadius:
            BorderRadius.vertical(
              top: Radius.circular(
                30,
              ),
            ),
          ),

          child: child,
        );
      },
    );
  }
}