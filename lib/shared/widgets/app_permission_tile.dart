import 'package:flutter/material.dart';

class AppPermissionTile
    extends StatelessWidget {

  final String permission;

  final bool enabled;

  final ValueChanged<bool>
  onChanged;

  const AppPermissionTile({

    super.key,

    required this.permission,

    required this.enabled,

    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
      const EdgeInsets.symmetric(

        horizontal: 18,

        vertical: 16,
      ),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(16),
      ),

      child: Row(

        children: [

          Expanded(

            child: Text(

              permission,

              style: const TextStyle(

                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),

          Switch(

            value: enabled,

            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}