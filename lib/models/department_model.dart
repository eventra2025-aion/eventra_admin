// =======================================================
// department_model.dart
// ENTERPRISE IAM ARCHITECTURE
// =======================================================

class DepartmentModel {
  final String id;
  final String name;
  final String? description;
  final DateTime? createdAt;

  DepartmentModel({
    required this.id,
    required this.name,
    this.description,
    this.createdAt,
  });

  factory DepartmentModel.fromJson(Map<String, dynamic> json) {
    return DepartmentModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      createdAt: json['created_at'] != null 
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
    };
  }
}
