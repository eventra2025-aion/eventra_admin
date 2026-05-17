// =======================================================
// permission_group_model.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

import 'permission_model.dart';

class PermissionGroupModel {
  final String id;
  final String name;
  final String? description;
  final List<PermissionModel> permissions;

  PermissionGroupModel({
    required this.id,
    required this.name,
    this.description,
    this.permissions = const [],
  });

  factory PermissionGroupModel.fromJson(Map<String, dynamic> json) {
    final List<PermissionModel> permsList = [];
    if (json['permission_group_items'] != null) {
      for (var item in (json['permission_group_items'] as List)) {
        if (item['permissions'] != null) {
          permsList.add(PermissionModel.fromJson(item['permissions']));
        }
      }
    }

    return PermissionGroupModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      permissions: permsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
    };
  }
}
