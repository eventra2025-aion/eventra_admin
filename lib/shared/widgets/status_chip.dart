import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {

  final String status;

  const StatusChip({

    super.key,

    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    Color color = Colors.grey;

    if (status == 'Active') {
      color = Colors.green;
    }

    else if (status == 'Blocked') {
      color = Colors.red;
    }

    else if (status == 'Pending') {
      color = Colors.orange;
    }

    return Container(

      padding:
      const EdgeInsets.symmetric(

        horizontal: 14,

        vertical: 8,
      ),

      decoration: BoxDecoration(

        color:
        color.withOpacity(0.12),

        borderRadius:
        BorderRadius.circular(30),
      ),

      child: Text(

        status,

        style: TextStyle(

          color: color,

          fontWeight:
          FontWeight.w600,
        ),
      ),
    );
  }
}