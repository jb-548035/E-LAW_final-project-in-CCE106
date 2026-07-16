import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/product_model.dart';
import 'product_seed_data.dart';
import 'product_service.dart';

class ProductSeedService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ProductService _productService = ProductService();

  /// Check if products already seeded
  Future<bool> isProductsSeeded() async {
    try {
      final snapshot = await _firestore.collection('products').limit(1).get();
      return snapshot.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Seed all products from sample data
  Future<void> seedProducts() async {
    try {
      final isSeeded = await isProductsSeeded();
      if (isSeeded) {
        print('Products already seeded, skipping...');
        return;
      }

      print('Starting product seeding...');

      for (int i = 0; i < ProductSeedData.products.length; i++) {
        final productData = ProductSeedData.products[i];

        final product = ProductModel(
          id: '', // Will be generated
          itemNumber: '', // Will be auto-generated
          name: productData['name'] ?? '',
          price: (productData['price'] ?? 0).toDouble(),
          description: productData['description'] ?? '',
          category: productData['category'] ?? '',
          images: [productData['image'] ?? ''],
          dimensions: productData['dimensions'] ?? {},
          weight: productData['weight'] ?? {},
          maxWattage: productData['maxWattage'] ?? {},
          materials: List<String>.from(productData['materials'] ?? []),
          specifications: {},
          colorOptions: [],
          stockQuantity: 50,
          isAvailable: true,
          inStock: true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        await _productService.addProduct(product);
        print(
          'Seeded: ${productData['name']} (${i + 1}/${ProductSeedData.products.length})',
        );
      }

      print('Product seeding completed successfully!');
    } catch (e) {
      print('Error seeding products: $e');
      throw Exception('Failed to seed products: $e');
    }
  }

  /// Clear all products (for testing/reset)
  Future<void> clearProducts() async {
    try {
      final snapshot = await _firestore.collection('products').get();
      for (final doc in snapshot.docs) {
        await doc.reference.delete();
      }
      print('All products cleared');
    } catch (e) {
      throw Exception('Failed to clear products: $e');
    }
  }
}
