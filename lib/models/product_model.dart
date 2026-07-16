import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String itemNumber;
  final String name;
  final String description;
  final double price;
  final String category;
  final List<String> images;
  final Map<String, dynamic> dimensions; // {Small, Medium, Large with L, W, H}
  final Map<String, dynamic> weight; // {Small, Medium, Linear in lbs}
  final Map<String, dynamic> maxWattage; // {Small, Medium, Linear in W}
  final List<String> materials;
  final Map<String, String> specifications;
  final List<String> colorOptions;
  final int stockQuantity;
  final bool isAvailable;
  final bool inStock;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.id,
    required this.itemNumber,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.images,
    required this.dimensions,
    required this.weight,
    required this.maxWattage,
    required this.materials,
    required this.specifications,
    required this.colorOptions,
    required this.stockQuantity,
    required this.isAvailable,
    required this.inStock,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'itemNumber': itemNumber,
    'name': name,
    'description': description,
    'price': price,
    'category': category,
    'images': images,
    'dimensions': dimensions,
    'weight': weight,
    'maxWattage': maxWattage,
    'materials': materials,
    'specifications': specifications,
    'colorOptions': colorOptions,
    'stockQuantity': stockQuantity,
    'isAvailable': isAvailable,
    'inStock': inStock,
    'createdAt': Timestamp.fromDate(createdAt),
    'updatedAt': Timestamp.fromDate(updatedAt),
  };

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] ?? '',
    itemNumber: json['itemNumber'] ?? '',
    name: json['name'] ?? '',
    description: json['description'] ?? '',
    price: (json['price'] ?? 0.0).toDouble(),
    category: json['category'] ?? '',
    images: List<String>.from(json['images'] ?? []),
    dimensions: json['dimensions'] ?? {},
    weight: json['weight'] ?? {},
    maxWattage: json['maxWattage'] ?? {},
    materials: List<String>.from(json['materials'] ?? []),
    specifications: Map<String, String>.from(json['specifications'] ?? {}),
    colorOptions: List<String>.from(json['colorOptions'] ?? []),
    stockQuantity: (json['stockQuantity'] ?? 0).toInt(),
    isAvailable: json['isAvailable'] ?? true,
    inStock: json['inStock'] ?? true,
    createdAt: json['createdAt'] != null
        ? (json['createdAt'] as Timestamp).toDate()
        : DateTime.now(),
    updatedAt: json['updatedAt'] != null
        ? (json['updatedAt'] as Timestamp).toDate()
        : DateTime.now(),
  );

  ProductModel copyWith({
    String? id,
    String? itemNumber,
    String? name,
    String? description,
    double? price,
    String? category,
    List<String>? images,
    Map<String, dynamic>? dimensions,
    Map<String, dynamic>? weight,
    Map<String, dynamic>? maxWattage,
    List<String>? materials,
    Map<String, String>? specifications,
    List<String>? colorOptions,
    int? stockQuantity,
    bool? isAvailable,
    bool? inStock,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      itemNumber: itemNumber ?? this.itemNumber,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      images: images ?? this.images,
      dimensions: dimensions ?? this.dimensions,
      weight: weight ?? this.weight,
      maxWattage: maxWattage ?? this.maxWattage,
      materials: materials ?? this.materials,
      specifications: specifications ?? this.specifications,
      colorOptions: colorOptions ?? this.colorOptions,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      isAvailable: isAvailable ?? this.isAvailable,
      inStock: inStock ?? this.inStock,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
