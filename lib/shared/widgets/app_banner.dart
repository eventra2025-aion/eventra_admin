import 'package:flutter/material.dart';

class AppBanner extends StatelessWidget {

  final String title;

  final String subtitle;

  final Color color;

  final IconData icon;

  const AppBanner({

    super.key,

    required this.title,

    required this.subtitle,

    required this.color,

    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding:
      const EdgeInsets.all(22),

      decoration: BoxDecoration(

        color:
        color.withOpacity(0.12),

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: Row(

        children: [

          Container(

            padding:
            const EdgeInsets.all(14),

            decoration: BoxDecoration(

              color:
              color.withOpacity(0.18),

              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style: TextStyle(

                    color: color,

                    fontWeight:
                    FontWeight.bold,

                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.black87,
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