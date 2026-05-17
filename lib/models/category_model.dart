class CategoryModel {
  final String id;
  final String name;
  final String? slug;
  final String? description;
  final String? icon;
  final String? imageUrl;
  final bool isActive;
  final int displayOrder;

  CategoryModel({
    required this.id,
    required this.name,
    this.slug,
    this.description,
    this.icon,
    this.imageUrl,
    this.isActive = true,
    this.displayOrder = 0,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString(),
      description: json['description']?.toString(),
      icon: json['icon']?.toString(),
      imageUrl: json['image_url']?.toString(),
      isActive: json['is_active'] ?? true,
      displayOrder: json['display_order'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'slug': slug ?? name.toLowerCase().replaceAll(' ', '-'),
      'description': description,
      'icon': icon,
      'image_url': imageUrl,
      'is_active': isActive,
      'display_order': displayOrder,
    };
  }
}