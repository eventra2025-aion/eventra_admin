import 'package:flutter/material.dart';

class AppDialog {

  static Future<void> show({

    required BuildContext context,

    required String title,

    required Widget content,
  }) async {

    await showDialog(

      context: context,

      builder: (context) {

        return Dialog(

          shape:
          RoundedRectangleBorder(

            borderRadius:
            BorderRadius.circular(
              24,
            ),
          ),

          child: Padding(

            padding:
            const EdgeInsets.all(24),

            child: Column(

              mainAxisSize:
              MainAxisSize.min,

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style:
                  const TextStyle(

                    fontSize: 22,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                content,
              ],
            ),
          ),
        );
      },
    );
  }
}