import 'package:flutter/material.dart';
import '../core/services/firestore_service.dart';
import '../core/services/cloudinary_service.dart';
import '../core/services/product_service.dart';
import '../core/services/product_seed_service.dart';
import '../models/product_model.dart';
import 'dart:io';

class ProductProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final CloudinaryService _cloudinaryService = CloudinaryService();
  final ProductService _productService = ProductService();
  final ProductSeedService _seedService = ProductSeedService();

  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];
  List<String> _categories = [];
  bool _isLoading = false;
  String? _error;
  String _selectedCategory = 'All';

  List<ProductModel> get products => _filteredProducts;
  List<ProductModel> get allProducts => _products;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectedCategory;

  // Initialize products (seed if needed)
  Future<void> initializeProducts() async {
    try {
      final isSeeded = await _seedService.isProductsSeeded();
      if (!isSeeded) {
        await _seedService.seedProducts();
      }
      await loadProducts();
      await loadCategories();
    } catch (e) {
      _error = 'Failed to initialize products: $e';
      notifyListeners();
    }
  }

  // Load all products
  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _products = await _productService.getAllProducts();
      _filteredProducts = _products;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load categories dynamically from products
  Future<void> loadCategories() async {
    try {
      if (_products.isEmpty) {
        await loadProducts();
      }

      _categories = ['All'];
      final uniqueCategories = <String>{};

      for (final product in _products) {
        uniqueCategories.add(product.category);
      }

      _categories.addAll(uniqueCategories.toList()..sort());
      notifyListeners();
    } catch (e) {
      // Fallback to default categories
      _categories = [
        'All',
        'Wall Lamps',
        'Ceiling Lamps',
        'Droplights',
        'Chandeliers',
      ];
      notifyListeners();
    }
  }

  // Filter by category
  void filterByCategory(String category) {
    _selectedCategory = category;
    if (category == 'All') {
      _filteredProducts = _products;
    } else {
      _filteredProducts = _products
          .where((product) => product.category == category)
          .toList();
    }
    notifyListeners();
  }

  // Search products
  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredProducts = _selectedCategory == 'All'
          ? _products
          : _products
                .where((product) => product.category == _selectedCategory)
                .toList();
    } else {
      _filteredProducts = _products
          .where(
            (product) =>
                product.name.toLowerCase().contains(query.toLowerCase()) ||
                product.description.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
    notifyListeners();
  }

  // Get product by ID
  ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  // Add product with images and auto-generated item number
  Future<bool> addProduct({
    required String name,
    required String description,
    required double price,
    required String category,
    required Map<String, dynamic> dimensions,
    required Map<String, dynamic> weight,
    required Map<String, dynamic> maxWattage,
    required List<String> materials,
    required List<String> colorOptions,
    required Map<String, String> specifications,
    required List<dynamic> imageFiles, // Can be File or String URLs
    required int stockQuantity,
    required bool isAvailable,
    required bool inStock,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      List<String> imageUrls = [];

      // Handle both File objects and existing URLs
      for (final image in imageFiles) {
        if (image is File) {
          final url = await _cloudinaryService.uploadImage(image);
          imageUrls.add(url);
        } else if (image is String) {
          imageUrls.add(image);
        }
      }

      final product = ProductModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        itemNumber: '', // Will be auto-generated
        name: name,
        description: description,
        price: price,
        category: category,
        images: imageUrls,
        dimensions: dimensions,
        weight: weight,
        maxWattage: maxWattage,
        materials: materials,
        specifications: specifications,
        colorOptions: colorOptions,
        stockQuantity: stockQuantity,
        isAvailable: isAvailable,
        inStock: inStock,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Use product service which auto-generates item number
      await _productService.addProduct(product);
      await loadProducts(); // Refresh list
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update product
  Future<bool> updateProduct({
    required String productId,
    String? name,
    String? description,
    double? price,
    String? category,
    Map<String, dynamic>? dimensions,
    Map<String, dynamic>? weight,
    Map<String, dynamic>? maxWattage,
    List<String>? materials,
    List<String>? colorOptions,
    Map<String, String>? specifications,
    List<dynamic>? imageFiles, // Can be File or String URLs
    int? stockQuantity,
    bool? isAvailable,
    bool? inStock,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final existingProduct = getProductById(productId);
      if (existingProduct == null) {
        throw Exception('Product not found');
      }

      List<String> imageUrls = existingProduct.images;

      // If new images are provided
      if (imageFiles != null && imageFiles.isNotEmpty) {
        List<String> newUrls = [];
        for (final image in imageFiles) {
          if (image is File) {
            final url = await _cloudinaryService.uploadImage(image);
            newUrls.add(url);
          } else if (image is String) {
            newUrls.add(image);
          }
        }
        imageUrls = newUrls;
      }

      final updatedProduct = existingProduct.copyWith(
        name: name,
        description: description,
        price: price,
        category: category,
        dimensions: dimensions,
        weight: weight,
        maxWattage: maxWattage,
        materials: materials,
        colorOptions: colorOptions,
        specifications: specifications,
        images: imageFiles != null ? imageUrls : null,
        stockQuantity: stockQuantity,
        isAvailable: isAvailable,
        inStock: inStock,
        updatedAt: DateTime.now(),
      );

      await _productService.updateProduct(updatedProduct);
      await loadProducts(); // Refresh list
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete product
  Future<bool> deleteProduct(String productId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final product = getProductById(productId);
      if (product != null) {
        // Delete images from Cloudinary
        for (final imageUrl in product.images) {
          await _cloudinaryService.deleteImage(imageUrl);
        }
      }

      await _firestoreService.deleteProduct(productId);
      await loadProducts(); // Refresh list
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
