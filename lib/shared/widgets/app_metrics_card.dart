import 'package:flutter/material.dart';

class AppMetricsCard
    extends StatelessWidget {

  final String title;

  final String value;

  final String growth;

  final IconData icon;

  const AppMetricsCard({

    super.key,

    required this.title,

    required this.value,

    required this.growth,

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
                ),
              ),

              Icon(
                icon,
                color: Colors.deepPurple,
              ),
            ],
          ),

          const SizedBox(height: 20),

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

            growth,

            style: const TextStyle(

              color: Colors.green,

              fontWeight:
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}