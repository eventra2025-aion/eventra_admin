import 'package:flutter/material.dart';

import 'app_button.dart';

class AppFormActions
    extends StatelessWidget {

  final VoidCallback onSave;

  final VoidCallback? onCancel;

  const AppFormActions({

    super.key,

    required this.onSave,

    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      mainAxisAlignment:
      MainAxisAlignment.end,

      children: [

        if (onCancel != null) ...[

          TextButton(

            onPressed: onCancel,

            child: const Text(
              'Cancel',
            ),
          ),

          const SizedBox(width: 12),
        ],

        AppButton(

          text: 'Save',

          onPressed: onSave,
        ),
      ],
    );
  }
}