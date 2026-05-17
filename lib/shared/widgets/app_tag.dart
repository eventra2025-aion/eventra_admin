import 'package:flutter/material.dart';

class AppTag extends StatelessWidget {

  final String text;

  final Color color;

  const AppTag({

    super.key,

    required this.text,

    this.color = Colors.deepPurple,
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
        color.withOpacity(0.10),

        borderRadius:
        BorderRadius.circular(30),
      ),

      child: Text(

        text,

        style: TextStyle(

          color: color,

          fontWeight:
          FontWeight.w600,
        ),
      ),
    );
  }
}