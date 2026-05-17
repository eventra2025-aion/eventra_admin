import 'package:flutter/material.dart';

class AppDivider extends StatelessWidget {

  const AppDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return const Divider(

      color: Color(0xFFE5E7EB),

      thickness: 1,

      height: 1,
    );
  }
}