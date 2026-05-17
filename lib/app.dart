// =======================================================
// app.dart
// FULL FIXED VERSION
// =======================================================

import 'package:flutter/material.dart';

import 'core/routes/app_routes.dart';
import 'core/routes/route_names.dart';

import 'core/theme/app_theme.dart';

class EventraAdminApp extends StatelessWidget {

  const EventraAdminApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'EVENTRA ADMIN PANEL',

      theme: AppTheme.lightTheme,

      initialRoute:
      RouteNames.login,

      routes:
      AppRoutes.routes,
    );
  }
}
