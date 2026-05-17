import 'package:flutter/material.dart';

class AppDetailCard
    extends StatelessWidget {

  final String label;

  final String value;

  final IconData? icon;

  const AppDetailCard({

    super.key,

    required this.label,

    required this.value,

    this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(18),
      ),

      child: Row(

        children: [

          if (icon != null) ...[

            Icon(
              icon,
              color: Colors.deepPurple,
            ),

            const SizedBox(width: 14),
          ],

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  label,

                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 6),

                Text(

                  value,

                  style: const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}