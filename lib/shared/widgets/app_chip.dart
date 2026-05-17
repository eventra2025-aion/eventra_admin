import 'package:flutter/material.dart';

class AppChip extends StatelessWidget {

  final String text;

  final Color? color;

  const AppChip({

    super.key,

    required this.text,

    this.color,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.symmetric(

        horizontal: 14,

        vertical: 8,
      ),

      decoration: BoxDecoration(

        color:
        (color ?? Colors.deepPurple)
            .withOpacity(0.12),

        borderRadius:
        BorderRadius.circular(30),
      ),

      child: Text(

        text,

        style: TextStyle(

          color:
          color ?? Colors.deepPurple,

          fontWeight:
          FontWeight.w600,
        ),
      ),
    );
  }
}