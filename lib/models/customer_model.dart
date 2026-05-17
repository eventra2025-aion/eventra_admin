// =======================================================
// customer_model.dart
// FULL FINAL FIXED VERSION
// =======================================================

class CustomerModel {

  // =====================================================
  // CUSTOMER TABLE
  // =====================================================

  final String id;

  final String? customerCode;

  final String customerType;

  final String loyaltyLevel;

  final double walletBalance;

  final int rewardPoints;

  final int totalBookings;

  final double totalSpent;

  final bool isPremium;

  final bool isBlacklisted;

  // =====================================================
  // USER TABLE
  // =====================================================

  final String fullName;

  final String email;

  final String? phone;

  final String? profilePic;

  final String status;

  final bool isVerified;

  // =====================================================
  // CONSTRUCTOR
  // =====================================================

  const CustomerModel({

    required this.id,

    required this.customerCode,

    required this.customerType,

    required this.loyaltyLevel,

    required this.walletBalance,

    required this.rewardPoints,

    required this.totalBookings,

    required this.totalSpent,

    required this.isPremium,

    required this.isBlacklisted,

    required this.fullName,

    required this.email,

    required this.phone,

    required this.profilePic,

    required this.status,

    required this.isVerified,
  });

  // =====================================================
  // FROM JSON
  // =====================================================

  factory CustomerModel.fromJson(
      Map<String, dynamic> json,
      ) {

    // ===================================================
    // JOINED USER DATA
    // ===================================================

    final Map<String, dynamic> user =
    json['users'] != null
        ? Map<String, dynamic>.from(
      json['users'],
    )
        : json['users!customers_user_uid_fkey'] != null
        ? Map<String, dynamic>.from(
      json['users!customers_user_uid_fkey'],
    )
        : json['user'] != null
        ? Map<String, dynamic>.from(
      json['user'],
    )
        : {};

    return CustomerModel(

      // =================================================
      // CUSTOMER TABLE
      // =================================================

      id:
      json['id']?.toString() ?? '',

      customerCode:
      json['customer_code']
          ?.toString(),

      customerType:
      json['customer_type']
          ?.toString() ??
          'regular',

      loyaltyLevel:
      json['loyalty_level']
          ?.toString() ??
          'bronze',

      walletBalance:
      (json['wallet_balance'] ?? 0)
          .toDouble(),

      rewardPoints:
      json['reward_points'] ?? 0,

      totalBookings:
      json['total_bookings'] ?? 0,

      totalSpent:
      (json['total_spent'] ?? 0)
          .toDouble(),

      isPremium:
      json['is_premium'] ?? false,

      isBlacklisted:
      json['is_blacklisted'] ?? false,

      // =================================================
      // USER TABLE
      // =================================================

      fullName:
      user['full_name']
          ?.toString() ??
          'Unknown',

      email:
      user['email']
          ?.toString() ??
          '',

      phone:
      user['phone']
          ?.toString(),

      profilePic:
      user['profile_pic']
          ?.toString(),

      status:
      user['status']
          ?.toString() ??
          'active',

      isVerified:
      user['is_verified'] ?? false,
    );
  }

  // =====================================================
  // TO JSON
  // =====================================================

  Map<String, dynamic> toJson() {

    return {

      'id': id,

      'customer_code':
      customerCode,

      'customer_type':
      customerType,

      'loyalty_level':
      loyaltyLevel,

      'wallet_balance':
      walletBalance,

      'reward_points':
      rewardPoints,

      'total_bookings':
      totalBookings,

      'total_spent':
      totalSpent,

      'is_premium':
      isPremium,

      'is_blacklisted':
      isBlacklisted,

      'full_name':
      fullName,

      'email':
      email,

      'phone':
      phone,

      'profile_pic':
      profilePic,

      'status':
      status,

      'is_verified':
      isVerified,
    };
  }
}
