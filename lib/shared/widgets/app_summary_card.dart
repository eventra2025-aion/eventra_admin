import 'package:flutter/material.dart';

class AppSummaryCard
    extends StatelessWidget {

  final String title;

  final String value;

  final String description;

  final IconData icon;

  const AppSummaryCard({

    super.key,

    required this.title,

    required this.value,

    required this.description,

    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      const EdgeInsets.all(22),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Text(

                title,

                style: const TextStyle(

                  color: Colors.grey,

                  fontWeight:
                  FontWeight.w500,
                ),
              ),

              Icon(
                icon,
                color: Colors.deepPurple,
              ),
            ],
          ),

          const SizedBox(height: 22),

          Text(

            value,

            style: const TextStyle(

              fontSize: 30,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            description,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}