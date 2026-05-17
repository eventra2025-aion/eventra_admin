// =======================================================
// admin_shell.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

import 'package:flutter/material.dart';
import 'sidebar.dart';

class AdminShell extends StatelessWidget {
  final Widget child;
  final String currentRoute;

  const AdminShell({
    super.key,
    required this.child,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Row(
        children: [
          // =================================================
          // SIDEBAR (Fixed Width)
          // =================================================
          const Sidebar(),

          // =================================================
          // MAIN CONTENT
          // =================================================
          Expanded(
            child: child,
          ),
        ],
      ),
    );
  }
}
