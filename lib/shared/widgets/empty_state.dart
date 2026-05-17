import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {

  final String title;

  final String subtitle;

  final IconData icon;

  const EmptyState({

    super.key,

    required this.title,

    required this.subtitle,

    this.icon =
        Icons.inbox_outlined,
  });

  @override
  Widget build(BuildContext context) {

    return Center(

      child: Column(

        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(

            icon,

            size: 70,

            color: Colors.grey.shade400,
          ),

          const SizedBox(height: 20),

          Text(

            title,

            style: const TextStyle(

              fontSize: 22,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            subtitle,

            textAlign:
            TextAlign.center,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}