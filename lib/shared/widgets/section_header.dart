import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {

  final String title;

  final String subtitle;

  final Widget? action;

  const SectionHeader({

    super.key,

    required this.title,

    required this.subtitle,

    this.action,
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

        if (action != null)
          action!,
      ],
    );
  }
}