import 'package:flutter/material.dart';

class AppRevenueCard
    extends StatelessWidget {

  final String title;

  final String amount;

  final String growth;

  const AppRevenueCard({

    super.key,

    required this.title,

    required this.amount,

    required this.growth,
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

          const Icon(

            Icons.currency_rupee,

            color: Colors.green,

            size: 28,
          ),

          const SizedBox(height: 18),

          Text(

            amount,

            style: const TextStyle(

              fontSize: 30,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            title,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 12),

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