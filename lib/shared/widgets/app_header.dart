import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {

  final String title;

  final String subtitle;

  final Widget? trailing;

  const AppHeader({

    super.key,

    required this.title,

    required this.subtitle,

    this.trailing,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Expanded(

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Text(

                title,

                style: const TextStyle(

                  fontSize: 34,

                  fontWeight:
                  FontWeight.bold,

                  color:
                  Color(0xFF111827),
                ),
              ),

              const SizedBox(height: 8),

              Text(

                subtitle,

                style: const TextStyle(

                  color: Colors.grey,

                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),

        if (trailing != null)
          trailing!,
      ],
    );
  }
}