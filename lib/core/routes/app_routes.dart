// =======================================================
// app_routes.dart
// ENTERPRISE IAM ARCHITECTURE — FIXED VERSION
// =======================================================

import 'package:flutter/material.dart';
import 'route_names.dart';

// Screens
import '../../screens/login_screen.dart';
import '../../screens/dashboard_screen.dart';
import '../../screens/customers_screen.dart';
import '../../screens/vendor_list_screen.dart';
import '../../screens/staff_access_screen.dart';
import '../../screens/roles_screen.dart';
import '../../screens/permissions_screen.dart';
import '../../screens/departments_screen.dart';
import '../../screens/audit_logs_screen.dart';

import '../../marketplace/categories_screen.dart';
import '../../marketplace/functions_screen.dart';

class AppRoutes {
  static const String initial = RouteNames.login;

  static final Map<String, WidgetBuilder> routes = {
    RouteNames.login: (context) => const LoginScreen(),
    RouteNames.dashboard: (context) => const DashboardScreen(),
    
    // Marketplace
    RouteNames.customers: (context) => const CustomersScreen(),
    RouteNames.vendors: (context) => const VendorListScreen(),
    RouteNames.categories: (context) => const CategoriesScreen(),
    RouteNames.functions: (context) => const FunctionsScreen(),

    // IAM System
    RouteNames.staffAccess: (context) => const StaffAccessScreen(),
    RouteNames.roles: (context) => const RolesScreen(),
    RouteNames.permissions: (context) => const PermissionsScreen(),
    RouteNames.departments: (context) => const DepartmentsScreen(),
    RouteNames.auditLogs: (context) => const AuditLogsScreen(),
  };
}
