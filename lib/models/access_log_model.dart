class AccessLogModel {
  final String id;
  final String? staffId;
  final String action;
  final String resource;
  final String? resourceId;
  final Map<String, dynamic>? oldData;
  final Map<String, dynamic>? newData;
  final String? ipAddress;
  final String? userAgent;
  final DateTime createdAt;

  // Joined data
  final String? staffName;

  AccessLogModel({
    required this.id,
    this.staffId,
    required this.action,
    required this.resource,
    this.resourceId,
    this.oldData,
    this.newData,
    this.ipAddress,
    this.userAgent,
    required this.createdAt,
    this.staffName,
  });

  factory AccessLogModel.fromJson(Map<String, dynamic> json) {
    return AccessLogModel(
      id: json['id'],
      staffId: json['staff_id'],
      action: json['action'],
      resource: json['resource'],
      resourceId: json['resource_id'],
      oldData: json['old_data'],
      newData: json['new_data'],
      ipAddress: json['ip_address'],
      userAgent: json['user_agent'],
      createdAt: DateTime.parse(json['created_at']),
      staffName: json['staff_accounts']?['full_name'],
    );
  }
}
