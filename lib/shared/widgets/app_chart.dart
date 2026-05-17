import 'package:flutter/material.dart';

class AppChart extends StatelessWidget {

  final String title;

  final Widget child;

  final double height;

  const AppChart({

    super.key,

    required this.title,

    required this.child,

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

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withOpacity(
              0.03,
            ),

            blurRadius: 20,

            offset:
            const Offset(0, 10),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(

            title,

            style: const TextStyle(

              fontSize: 22,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }
}