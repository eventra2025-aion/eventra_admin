import 'package:flutter/material.dart';

class AppEmptyChart
    extends StatelessWidget {

  final String message;

  const AppEmptyChart({

    super.key,

    this.message =
    'No chart data available',
  });

  @override
  Widget build(BuildContext context) {

    return Center(

      child: Column(

        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(

            Icons.bar_chart,

            size: 60,

            color: Colors.grey.shade400,
          ),

          const SizedBox(height: 16),

          Text(

            message,

            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}