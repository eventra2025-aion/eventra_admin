import 'package:flutter/material.dart';

class AppChartLegend
    extends StatelessWidget {

  final Color color;

  final String label;

  const AppChartLegend({

    super.key,

    required this.color,

    required this.label,
  });

  @override
  Widget build(BuildContext context) {

    return Row(

      mainAxisSize:
      MainAxisSize.min,

      children: [

        Container(

          width: 14,

          height: 14,

          decoration: BoxDecoration(

            color: color,

            borderRadius:
            BorderRadius.circular(4),
          ),
        ),

        const SizedBox(width: 8),

        Text(

          label,

          style: const TextStyle(

            fontWeight:
            FontWeight.w500,
          ),
        ),
      ],
    );
  }
}