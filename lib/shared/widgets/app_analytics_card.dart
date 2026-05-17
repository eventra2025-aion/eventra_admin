import 'package:flutter/material.dart';

class AppAnalyticsCard
    extends StatelessWidget {

  final String title;

  final Widget chart;

  final double height;

  const AppAnalyticsCard({

    super.key,

    required this.title,

    required this.chart,

    this.height = 320,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      height: height,

      padding:
      const EdgeInsets.all(24),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(

            title,

            style: const TextStyle(

              fontSize: 20,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: chart,
          ),
        ],
      ),
    );
  }
}