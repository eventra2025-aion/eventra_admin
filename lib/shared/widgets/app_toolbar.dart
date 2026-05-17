import 'package:flutter/material.dart';

class AppToolbar extends StatelessWidget {

  final String title;

  final List<Widget>? actions;

  const AppToolbar({

    super.key,

    required this.title,

    this.actions,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      children: [

        Text(

          title,

          style: const TextStyle(

            fontSize: 26,

            fontWeight:
            FontWeight.bold,
          ),
        ),

        const Spacer(),

        if (actions != null)
          ...actions!,
      ],
    );
  }
}