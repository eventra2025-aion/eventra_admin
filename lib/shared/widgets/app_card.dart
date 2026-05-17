import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {

  final Widget child;

  final EdgeInsetsGeometry? padding;

  final double borderRadius;

  const AppCard({

    super.key,

    required this.child,

    this.padding,

    this.borderRadius = 22,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding:
      padding ??
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(
          borderRadius,
        ),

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

      child: child,
    );
  }
}