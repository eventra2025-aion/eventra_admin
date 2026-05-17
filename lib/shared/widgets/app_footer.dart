import 'package:flutter/material.dart';

class AppFooter extends StatelessWidget {

  final String text;

  const AppFooter({

    super.key,

    required this.text,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding:
      const EdgeInsets.symmetric(
        vertical: 20,
      ),

      child: Center(

        child: Text(

          text,

          style: const TextStyle(

            color: Colors.grey,

            fontSize: 13,
          ),
        ),
      ),
    );
  }
}