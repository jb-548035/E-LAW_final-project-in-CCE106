import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elaw_final_project/models/order_model.dart';
import 'package:elaw_final_project/models/product_model.dart';
import 'package:elaw_final_project/models/user_model.dart';
import 'firebase_service.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseService().firestore;

  // ========== Users ==========
  Future<UserModel?> getUser(String userId) async {
    try {
      print("🔍 Getting user document: $userId");

      final doc = await _firestore.collection('users').doc(userId).get();

      print("🔍 Document exists: ${doc.exists}");

      if (!doc.exists) {
        print("⚠️ User document not found for: $userId");
        return null;
      }

      final data = doc.data();
      print("🔍 User data: $data");

      return UserModel.fromJson(data!);
    } catch (e) {
      print("❌ GET USER ERROR: $e");
      // ✅ Re-throw the error so the caller can handle it
      rethrow;
    }
  }

  Future<List<UserModel>> getUsers() async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs
          .map((doc) => UserModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    try {
      print("🔍 Updating user: $userId");

      // Check if document exists first
      final doc = await _firestore.collection('users').doc(userId).get();

      if (doc.exists) {
        // Update existing document
        await _firestore.collection('users').doc(userId).update({
          ...data,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        print("✅ User updated: $userId");
      } else {
        // Create new document
        await _firestore.collection('users').doc(userId).set({
          ...data,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
        print("✅ User created: $userId");
      }
    } catch (e) {
      print("❌ Failed to update user: $e");
      rethrow;
    }
  }

  // ========== Products ==========
  Future<List<ProductModel>> getProducts({
    String? category,
    String? searchQuery,
    bool? isAvailable,
  }) async {
    try {
      Query query = _firestore.collection('products');

      if (category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }

      if (isAvailable != null) {
        query = query.where('isAvailable', isEqualTo: isAvailable);
      }

      // Note: Firestore doesn't support full-text search.
      // Search is handled client-side in ProductProvider.searchProducts().
      // Server-side prefix query kept as fallback only when no other filter is active.
      if (searchQuery != null &&
          searchQuery.isNotEmpty &&
          category == null &&
          isAvailable == null) {
        query = query
            .where('name', isGreaterThanOrEqualTo: searchQuery)
            .where('name', isLessThan: '$searchQuery\uf8ff');
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map(
            (doc) => ProductModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to get products: $e');
    }
  }

  Future<ProductModel?> getProduct(String productId) async {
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

  Future<void> addProduct(ProductModel product) async {
    try {
      await _firestore
          .collection('products')
          .doc(product.id)
          .set(product.toJson());
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  Future<void> updateProduct(
    String productId,
    Map<String, dynamic> data,
  ) async {
    try {
      await _firestore.collection('products').doc(productId).update({
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      await _firestore.collection('products').doc(productId).delete();
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }

  // ========== Orders ==========
  Future<List<OrderModel>> getOrders({
    String? userId,
    String? status,
    bool isAdmin = false,
  }) async {
    try {
      Query query = _firestore.collection('orders');

      print(
        '🔍 Firestore: getOrders called with userId: $userId, isAdmin: $isAdmin',
      );

      // Admin/staff see all orders; customers see only their own
      if (!isAdmin && userId != null && userId.isNotEmpty) {
        print('🔍 Firestore: Filtering by userId: $userId');
        query = query.where('userId', isEqualTo: userId);

        // ✅ TEMPORARY: Don't use orderBy when filtering by userId to avoid index requirement
        // This will work without an index but orders won't be sorted
        final snapshot = await query.get();
        print('🔍 Firestore: Found ${snapshot.docs.length} documents');

        final orders = snapshot.docs
            .map(
              (doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>),
            )
            .toList();

        // Sort manually after fetching
        orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));

        return orders;
      }

      // For admin (no userId filter), use orderBy
      query = query.orderBy('orderDate', descending: true);

      if (status != null && status.isNotEmpty && status != 'all') {
        print('🔍 Firestore: Filtering by status: $status');
        query = query.where('status', isEqualTo: status);
      }

      final snapshot = await query.get();
      print('🔍 Firestore: Found ${snapshot.docs.length} documents');

      return snapshot.docs
          .map((doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('❌ Firestore: Error getting orders: $e');
      throw Exception('Failed to get orders: $e');
    }
  }

  Future<void> addOrder(OrderModel order) async {
    try {
      // ✅ Ensure items are properly serialized
      final orderData = order.toJson();

      // Debug: Print the order data
      print('📦 Saving order: ${orderData['id']}');
      print('📦 Items: ${orderData['items']}');

      await _firestore.collection('orders').doc(order.id).set(orderData);
    } catch (e) {
      throw Exception('Failed to add order: $e');
    }
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      await _firestore.collection('orders').doc(orderId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to update order status: $e');
    }
  }

  /// Listens to real-time order status changes for a specific user.
  /// Used to fire in-app notifications when admin/staff updates an order.
  Stream<List<OrderModel>> watchUserOrders(String userId) {
    print('🔍 Firestore: watchUserOrders started for userId: $userId');

    // ✅ Without orderBy to avoid index requirement
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        // .orderBy('orderDate', descending: true) // ← Comment out temporarily
        .snapshots()
        .map((snapshot) {
          print(
            '🔍 Firestore: watchUserOrders received ${snapshot.docs.length} documents',
          );
          final orders = snapshot.docs
              .map(
                (doc) =>
                    OrderModel.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();

          // Sort manually
          orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));

          return orders;
        });
  }

  // ========== Categories ==========
  Future<List<String>> getCategories() async {
    try {
      final snapshot = await _firestore.collection('categories').get();
      return snapshot.docs.map((doc) => doc['name'] as String).toList();
    } catch (e) {
      throw Exception('Failed to get categories: $e');
    }
  }

  // ========== Atomic Stock Deduction ==========
  /// Atomically deducts stock for each cart item. Throws if any item
  /// goes below zero (race-condition safe).
  Future<void> deductStock(Map<String, int> productQuantities) async {
    await _firestore.runTransaction((transaction) async {
      // Read phase
      final Map<String, DocumentSnapshot> docs = {};
      for (final productId in productQuantities.keys) {
        final ref = _firestore.collection('products').doc(productId);
        docs[productId] = await transaction.get(ref);
      }

      // Validate phase
      for (final entry in productQuantities.entries) {
        final doc = docs[entry.key];
        if (doc == null || !doc.exists) continue;
        final currentStock =
            ((doc.data() as Map<String, dynamic>)['stockQuantity'] ?? 0)
                .toInt();
        if (currentStock < entry.value) {
          throw Exception(
            'Insufficient stock for product ${entry.key}. '
            'Available: $currentStock, Requested: ${entry.value}',
          );
        }
      }

      // Write phase
      for (final entry in productQuantities.entries) {
        final doc = docs[entry.key];
        if (doc == null || !doc.exists) continue;
        final currentStock =
            ((doc.data() as Map<String, dynamic>)['stockQuantity'] ?? 0)
                .toInt();
        transaction.update(_firestore.collection('products').doc(entry.key), {
          'stockQuantity': currentStock - entry.value,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    });
  }
}
