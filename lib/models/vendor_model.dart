// lib/models/vendor_model.dart

class Vendor {  final String id;
final String userUid;
final String? vendorCode;
final String businessName;
final String? businessType;
final String? businessEmail;
final String? businessPhone;
final String? businessLogo;
final String? status;
final double rating;
final int totalBookings;
final double totalRevenue;
final DateTime createdAt;
final bool isVerified;

Vendor({
  required this.id,
  required this.userUid,
  this.vendorCode,
  required this.businessName,
  this.businessType,
  this.businessEmail,
  this.businessPhone,
  this.businessLogo,
  this.status,
  this.rating = 0,
  this.totalBookings = 0,
  this.totalRevenue = 0,
  required this.createdAt,
  this.isVerified = false,
});

factory Vendor.fromJson(Map<String, dynamic> json) {
  return Vendor(
    id: json['id']?.toString() ?? '',
    userUid: json['user_uid']?.toString() ?? '',
    vendorCode: json['vendor_code']?.toString(),
    businessName: json['business_name']?.toString() ?? 'Unknown Business',
    businessType: json['business_type']?.toString(),
    businessEmail: json['business_email']?.toString(),
    businessPhone: json['business_phone']?.toString(),
    businessLogo: json['business_logo']?.toString(),
    status: json['status']?.toString() ?? 'active',
    rating: (json['rating'] ?? 0).toDouble(),
    totalBookings: (json['total_bookings'] ?? 0) is int
        ? json['total_bookings']
        : int.tryParse(json['total_bookings'].toString()) ?? 0,
    totalRevenue: (json['total_revenue'] ?? 0).toDouble(),
    createdAt: json['created_at'] != null
        ? DateTime.parse(json['created_at'].toString())
        : DateTime.now(),
    isVerified: json['is_verified'] ?? false,
  );
}
}