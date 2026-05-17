// =======================================================
// role_model.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

import 'permission_model.dart';

class RoleModel {
  final String id;
  final String name;
  final String displayName;
  final String? description;
  final bool isSystem;
  final DateTime? createdAt;
  
  // Joined Data
  final List<PermissionModel> permissions;

  RoleModel({
    required this.id,
    required this.name,
    required this.displayName,
    this.description,
    this.isSystem = false,
    this.createdAt,
    this.permissions = const [],
  });

  factory RoleModel.fromJson(Map<String, dynamic> json) {
    final List<PermissionModel> permsList = [];
    if (json['role_permissions'] != null) {
      for (var item in (json['role_permissions'] as List)) {
        if (item['permissions'] != null) {
          permsList.add(PermissionModel.fromJson(item['permissions']));
        }
      }
    }

    return RoleModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      displayName: json['display_name']?.toString() ?? '',
      description: json['description']?.toString(),
      isSystem: json['is_system'] ?? false,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      permissions: permsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'display_name': displayName,
      'description': description,
      'is_system': isSystem,
    };
  }
}
