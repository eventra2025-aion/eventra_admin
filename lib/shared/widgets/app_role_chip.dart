import 'package:flutter/material.dart';

class AppRoleChip
    extends StatelessWidget {

  final String role;

  const AppRoleChip({

    super.key,

    required this.role,
  });

  @override
  Widget build(BuildContext context) {

    Color color = Colors.grey;

    switch (role) {

      case 'Admin':
        color = Colors.red;
        break;

      case 'Manager':
        color = Colors.orange;
        break;

      case 'Staff':
        color = Colors.blue;
        break;

      case 'Customer':
        color = Colors.green;
        break;
    }

    return Container(

      padding:
      const EdgeInsets.symmetric(

        horizontal: 14,

        vertical: 8,
      ),

      decoration: BoxDecoration(

        color:
        color.withOpacity(0.12),

        borderRadius:
        BorderRadius.circular(30),
      ),

      child: Text(

        role,

        style: TextStyle(

          color: color,

          fontWeight:
          FontWeight.bold,
        ),
      ),
    );
  }
}