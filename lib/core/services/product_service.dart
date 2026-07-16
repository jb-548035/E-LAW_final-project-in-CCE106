import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/product_model.dart';
import '../utils/category_helper.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Generate next item number for a category
  Future<String> generateItemNumber(String category) async {
    try {
      final prefix = CategoryHelper.getCategoryPrefix(category);

      // Query all products in this category
      final snapshot = await _firestore
          .collection('products')
          .where('category', isEqualTo: category)
          .get();

      // Extract all item numbers and find the highest number
      int maxNumber = 0;
      for (final doc in snapshot.docs) {
        final itemNumber = doc['itemNumber'] as String?;
        if (itemNumber != null && itemNumber.startsWith(prefix)) {
          final numberPart = itemNumber.replaceFirst(prefix + '-', '');
          final number = int.tryParse(numberPart) ?? 0;
          if (number > maxNumber) {
            maxNumber = number;
          }
        }
      }

      // Generate next item number
      final nextNumber = maxNumber + 1;
      return '$prefix-${nextNumber.toString().padLeft(3, '0')}';
    } catch (e) {
      throw Exception('Failed to generate item number: $e');
    }
  }

  /// Add new product
  Future<ProductModel> addProduct(ProductModel product) async {
    try {
      final docRef = _firestore.collection('products').doc();
      final itemNumber = await generateItemNumber(product.category);

      final newProduct = product.copyWith(
        id: docRef.id,
        itemNumber: itemNumber,
      );

      await docRef.set(newProduct.toJson());
      return newProduct;
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  /// Update product
  Future<void> updateProduct(ProductModel product) async {
    try {
      await _firestore
          .collection('products')
          .doc(product.id)
          .update(product.toJson());
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  /// Delete product
  Future<void> deleteProduct(String productId) async {
    try {
      await _firestore.collection('products').doc(productId).delete();
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }

  /// Get all products
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final snapshot = await _firestore.collection('products').get();
      return snapshot.docs
          .map((doc) => ProductModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to get products: $e');
    }
  }

  /// Get products by category
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final snapshot = await _firestore
          .collection('products')
          .where('category', isEqualTo: category)
          .get();
      return snapshot.docs
          .map((doc) => ProductModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to get products: $e');
    }
  }

  /// Get product by ID
  Future<ProductModel?> getProductById(String productId) async {
    try {
      final doc = await _firestore.collection('products').doc(productId).get();
      if (doc.exists) {
        return ProductModel.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get product: $e');
    }
  }

  /// Check if item number exists
  Future<bool> itemNumberExists(String itemNumber) async {
    try {
      final snapshot = await _firestore
          .collection('products')
          .where('itemNumber', isEqualTo: itemNumber)
          .get();
      return snapshot.docs.isNotEmpty;
    } catch (e) {
      throw Exception('Failed to check item number: $e');
    }
  }
}
