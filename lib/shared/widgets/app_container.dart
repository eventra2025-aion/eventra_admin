import 'package:flutter/material.dart';

class AppContainer extends StatelessWidget {

  final Widget child;

  final EdgeInsetsGeometry?
  padding;

  final Color? color;

  const AppContainer({

    super.key,

    required this.child,

    this.padding,

    this.color,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding:
      padding ??
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color:
        color ?? Colors.white,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: child,
    );
  }
}