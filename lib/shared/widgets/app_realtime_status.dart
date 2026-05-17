import 'package:flutter/material.dart';

class AppRealtimeStatus
    extends StatelessWidget {

  final bool online;

  final String label;

  const AppRealtimeStatus({

    super.key,

    required this.online,

    required this.label,
  });

  @override
  Widget build(BuildContext context) {

    final color =
    online
        ? Colors.green
        : Colors.red;

    return Row(

      mainAxisSize:
      MainAxisSize.min,

      children: [

        Container(

          width: 12,

          height: 12,

          decoration: BoxDecoration(

            color: color,

            shape: BoxShape.circle,
          ),
        ),

        const SizedBox(width: 8),

        Text(

          label,

          style: TextStyle(

            color: color,

            fontWeight:
            FontWeight.w600,
          ),
        ),
      ],
    );
  }
}