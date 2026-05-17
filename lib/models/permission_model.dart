// =======================================================
// permission_model.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

class PermissionModel {
  final String id;
  final String code;
  final String resource;
  final String action;
  final String? description;

  PermissionModel({
    required this.id,
    required this.code,
    required this.resource,
    required this.action,
    this.description,
  });

  factory PermissionModel.fromJson(Map<String, dynamic> json) {
    return PermissionModel(
      id: json['id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      resource: json['resource']?.toString() ?? '',
      action: json['action']?.toString() ?? '',
      description: json['description']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'resource': resource,
      'action': action,
      'description': description,
    };
  }
}
