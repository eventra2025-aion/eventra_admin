import 'package:flutter/material.dart';

import 'app_avatar.dart';

class AppProfileCard
    extends StatelessWidget {

  final String name;

  final String subtitle;

  final String? imageUrl;

  final Widget? trailing;

  const AppProfileCard({

    super.key,

    required this.name,

    required this.subtitle,

    this.imageUrl,

    this.trailing,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Row(

        children: [

          AppAvatar(
            imageUrl: imageUrl,
          ),

          const SizedBox(width: 16),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  name,

                  style: const TextStyle(

                    fontWeight:
                    FontWeight.bold,

                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                Text(

                  subtitle,

                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          if (trailing != null)
            trailing!,
        ],
      ),
    );
  }
}