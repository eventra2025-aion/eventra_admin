import 'package:flutter/material.dart';

class AppBadge extends StatelessWidget {

  final String text;

  final Color color;

  const AppBadge({

    super.key,

    required this.text,

    this.color = Colors.red,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.symmetric(

        horizontal: 10,

        vertical: 4,
      ),

      decoration: BoxDecoration(

        color:
        color.withOpacity(0.12),

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Text(

        text,

        style: TextStyle(

          color: color,

          fontWeight:
          FontWeight.w600,

          fontSize: 12,
        ),
      ),
    );
  }
}