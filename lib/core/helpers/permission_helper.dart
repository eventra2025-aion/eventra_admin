class PermissionHelper {

  static bool canManageCustomers(
      String role,
      ) {

    return [

      'admin',
      'super_admin',
      'support',
    ].contains(role);
  }

  static bool canManageFinance(
      String role,
      ) {

    return [

      'admin',
      'finance_manager',
      'super_admin',
    ].contains(role);
  }

  static bool canManageVendors(
      String role,
      ) {

    return [

      'admin',
      'vendor_manager',
      'super_admin',
    ].contains(role);
  }

  static bool isSuperAdmin(
      String role,
      ) {

    return role == 'super_admin';
  }
}