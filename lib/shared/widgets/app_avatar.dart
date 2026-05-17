import 'package:flutter/material.dart';

class AppAvatar extends StatelessWidget {

  final String? imageUrl;

  final double radius;

  final IconData? icon;

  const AppAvatar({

    super.key,

    this.imageUrl,

    this.radius = 24,

    this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return CircleAvatar(

      radius: radius,

      backgroundColor:
      const Color(0xFF4F46E5),

      backgroundImage:

      imageUrl != null

          ? NetworkImage(imageUrl!)

          : null,

      child:

      imageUrl == null

          ? Icon(

        icon ?? Icons.person,

        color: Colors.white,
      )

          : null,
    );
  }
}