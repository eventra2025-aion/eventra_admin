class FunctionModel {
  final String id;
  final String name;
  final String slug;

  final String? description;
  final String? shortDescription;
  final String? imageUrl;
  final String? icon;

  final List<String> searchKeywords;

  final double basePrice;

  final bool isActive;
  final bool isFeatured;

  final int displayOrder;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const FunctionModel({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.shortDescription,
    this.imageUrl,
    this.icon,
    this.searchKeywords = const [],
    this.basePrice = 0.0,
    this.isActive = true,
    this.isFeatured = false,
    this.displayOrder = 0,
    this.createdAt,
    this.updatedAt,
  });

  // =====================================================
  // FROM JSON
  // =====================================================

  factory FunctionModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return FunctionModel(
      id: json['id']?.toString() ?? '',

      name: json['name']?.toString() ?? '',

      slug: json['slug']?.toString() ?? '',

      description: json['description']?.toString(),

      shortDescription:
      json['short_description']?.toString(),

      imageUrl: json['image_url']?.toString(),

      icon: json['icon']?.toString(),

      searchKeywords:
      json['search_keywords'] != null
          ? List<String>.from(
        json['search_keywords'],
      )
          : [],

      basePrice:
      double.tryParse(
        json['base_price'].toString(),
      ) ??
          0.0,

      isActive: json['is_active'] ?? true,

      isFeatured: json['is_featured'] ?? false,

      displayOrder:
      int.tryParse(
        json['display_order'].toString(),
      ) ??
          0,

      createdAt: json['created_at'] != null
          ? DateTime.tryParse(
        json['created_at'].toString(),
      )
          : null,

      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(
        json['updated_at'].toString(),
      )
          : null,
    );
  }

  // =====================================================
  // TO JSON
  // =====================================================

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'name': name,
      'slug': slug,
      'description': description,
      'short_description': shortDescription,
      'image_url': imageUrl,
      'icon': icon,
      'search_keywords': searchKeywords,
      'base_price': basePrice,
      'is_active': isActive,
      'is_featured': isFeatured,
      'display_order': displayOrder,
    };

    // IMPORTANT
    // only include ID for updates

    if (id.isNotEmpty) {
      data['id'] = id;
    }

    return data;
  }

  // =====================================================
  // COPY WITH
  // =====================================================

  FunctionModel copyWith({
    String? id,
    String? name,
    String? slug,
    String? description,
    String? shortDescription,
    String? imageUrl,
    String? icon,
    List<String>? searchKeywords,
    double? basePrice,
    bool? isActive,
    bool? isFeatured,
    int? displayOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FunctionModel(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      shortDescription:
      shortDescription ?? this.shortDescription,
      imageUrl: imageUrl ?? this.imageUrl,
      icon: icon ?? this.icon,
      searchKeywords:
      searchKeywords ?? this.searchKeywords,
      basePrice: basePrice ?? this.basePrice,
      isActive: isActive ?? this.isActive,
      isFeatured: isFeatured ?? this.isFeatured,
      displayOrder:
      displayOrder ?? this.displayOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}