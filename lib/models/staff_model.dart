// =======================================================
// staff_model.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

import 'department_model.dart';
import 'role_model.dart';

enum EmploymentStatus { 
  draft, 
  pending_review, 
  approved, 
  active, 
  on_leave, 
  suspended, 
  terminated, 
  resigned 
}

enum OnboardingStage { 
  biodata_completed, 
  access_configured, 
  code_generated, 
  invitation_sent, 
  activated 
}

class StaffModel {
  final String id;
  final String? employeeCode;
  final String? userUid;
  
  // HR Biodata
  final String fullName;
  final String email;
  final String? phone;
  final DateTime? dob;
  final String? gender;
  final String? homeAddress;
  final String? profilePic;
  final Map<String, dynamic>? emergencyContact;
  
  // Employment Details
  final String? departmentId;
  final String? designation;
  final String? employmentType;
  final DateTime? joiningDate;
  final double? salary;
  
  // Lifecycle & Security
  final String primaryRole; 
  final EmploymentStatus status;
  final OnboardingStage currentStage;
  final String? activationToken;
  final bool isActive;
  final int accessLevel;
  
  final DateTime? createdAt;
  final DateTime? updatedAt;
  
  // Joined Data from public.users
  final DateTime? lastLoginAt;

  // Joined Data Objects
  final DepartmentModel? department;
  final List<RoleModel> roles;

  StaffModel({
    required this.id,
    this.employeeCode,
    this.userUid,
    required this.fullName,
    required this.email,
    this.phone,
    this.dob,
    this.gender,
    this.homeAddress,
    this.profilePic,
    this.emergencyContact,
    this.departmentId,
    this.designation,
    this.employmentType,
    this.joiningDate,
    this.salary,
    required this.primaryRole,
    required this.status,
    required this.currentStage,
    this.activationToken,
    this.isActive = false,
    this.accessLevel = 1,
    this.createdAt,
    this.updatedAt,
    this.lastLoginAt,
    this.department,
    this.roles = const [],
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    // Handle Department Join
    final deptData = json['departments'];
    final department = deptData != null ? DepartmentModel.fromJson(deptData) : null;

    // Handle Roles Join (via staff_roles junction)
    final List<RoleModel> rolesList = [];
    if (json['staff_roles'] != null) {
      for (var item in (json['staff_roles'] as List)) {
        if (item['roles'] != null) {
          rolesList.add(RoleModel.fromJson(item['roles']));
        }
      }
    }

    // Handle User Data Join (public.users)
    final userData = json['users'];
    final DateTime? lastLogin = userData?['last_login_at'] != null 
        ? DateTime.tryParse(userData['last_login_at'].toString()) 
        : null;

    return StaffModel(
      id: json['id']?.toString() ?? '',
      employeeCode: json['employee_code'],
      userUid: json['user_uid'],
      fullName: json['full_name'] ?? userData?['full_name'] ?? 'Unknown',
      email: json['email'] ?? userData?['email'] ?? '',
      phone: json['phone'] ?? userData?['phone'],
      dob: json['date_of_birth'] != null ? DateTime.tryParse(json['date_of_birth']) : null,
      gender: json['gender'],
      homeAddress: json['home_address'],
      profilePic: json['profile_pic'] ?? userData?['profile_pic'],
      emergencyContact: json['emergency_contact'] is Map ? Map<String, dynamic>.from(json['emergency_contact']) : null,
      departmentId: json['department_id'],
      designation: json['designation'],
      employmentType: json['employment_type'],
      joiningDate: json['joining_date'] != null ? DateTime.tryParse(json['joining_date']) : null,
      salary: json['salary'] != null ? double.tryParse(json['salary'].toString()) : null,
      primaryRole: json['role']?.toString() ?? 'viewer',
      status: EmploymentStatus.values.firstWhere(
        (e) => e.name == (json['status'] ?? 'draft'),
        orElse: () => EmploymentStatus.draft,
      ),
      currentStage: OnboardingStage.values.firstWhere(
        (e) => e.name == (json['current_stage'] ?? 'biodata_completed'),
        orElse: () => OnboardingStage.biodata_completed,
      ),
      activationToken: json['activation_token'],
      isActive: json['is_active'] ?? false,
      accessLevel: json['access_level'] ?? 1,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      lastLoginAt: lastLogin,
      department: department,
      roles: rolesList,
    );
  }

  Map<String, dynamic> toBiodataJson() {
    return {
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'date_of_birth': dob?.toIso8601String(),
      'gender': gender,
      'home_address': homeAddress,
      'profile_pic': profilePic,
      'emergency_contact': emergencyContact,
      'department_id': departmentId,
      'designation': designation,
      'employment_type': employmentType,
      'joining_date': joiningDate?.toIso8601String(),
      'salary': salary,
      'status': 'draft',
      'current_stage': 'biodata_completed',
      'is_active': false,
    };
  }
}
