import 'package:flutter/material.dart';
import '../core/services/firestore_service.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../core/services/notification_service.dart';
import 'dart:async';

class OrderProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<OrderModel> _orders = [];
  bool _isLoading = false;
  String? _error;
  StreamSubscription? _orderSubscription;
  String? _currentUserId;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // ✅ Load orders for a user or all orders for admin (KEEP THIS ONE)
  Future<void> loadOrders({
    String? userId,
    String? status,
    bool isAdmin = false,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _orders = await _firestoreService.getOrders(
        userId: userId,
        status: status,
        isAdmin: isAdmin,
      );

      // ✅ Start listening if userId is provided and not admin
      if (userId != null && !isAdmin) {
        listenToOrders(userId);
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Creates an order in Firestore and appends it to the local list.
  /// Returns the created [OrderModel] on success, null on failure.
  Future<OrderModel?> createOrder({
    required String userId,
    required String userName,
    required List<CartItemModel> items,
    required double totalAmount,
    required int loyaltyPointsEarned,
    required String pickupStore,
    required String pickupLocation,
    String? notes,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final orderId = DateTime.now().millisecondsSinceEpoch.toString();
      final order = OrderModel(
        id: orderId,
        userId: userId,
        userName: userName,
        items: items,
        totalAmount: totalAmount,
        loyaltyPointsEarned: loyaltyPointsEarned,
        status: 'pending',
        pickupStore: pickupStore,
        pickupLocation: pickupLocation,
        orderDate: DateTime.now(),
        updatedAt: DateTime.now(),
        notes: notes,
      );

      await _firestoreService.addOrder(order);

      // Prepend to local list so order history is up-to-date immediately
      _orders.insert(0, order);
      _isLoading = false;
      notifyListeners();
      return order;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  // ✅ Load ALL orders for admin (no status filter)
  Future<void> loadAllOrders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _orders = await _firestoreService.getOrders(
        status: null, // No status filter
        isAdmin: true,
      );
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update order status and fire in-app notification
  Future<bool> updateOrderStatus(
    String orderId,
    String status, {
    BuildContext? context,
    String? customerName,
  }) async {
    try {
      await _firestoreService.updateOrderStatus(orderId, status);

      // Update local list
      final index = _orders.indexWhere((order) => order.id == orderId);
      if (index != -1) {
        _orders[index] = _orders[index].copyWith(
          status: status,
          updatedAt: DateTime.now(),
        );
        notifyListeners();
      }

      // Show in-app notification to the staff/admin who made the change
      if (context != null) {
        final label = _getStatusLabel(status);
        NotificationService().showSuccess(
          context,
          'Order #${orderId.length > 6 ? orderId.substring(orderId.length - 6) : orderId} updated to $label',
        );
      }

      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Get order by ID
  OrderModel? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  // Get orders count by status
  Map<String, int> getOrderCounts() {
    final Map<String, int> counts = {
      'pending': 0,
      'ready_for_pickup': 0,
      'completed': 0,
      'cancelled': 0,
    };

    for (final order in _orders) {
      counts[order.status] = (counts[order.status] ?? 0) + 1;
    }

    return counts;
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'ready_for_pickup':
        return 'Ready for Pickup';
      case 'completed':
        return 'Completed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // ✅ Start listening to real-time order updates
  void listenToOrders(String userId) {
    print('🔍 OrderProvider: listenToOrders called for userId: $userId');

    // Cancel existing subscription if any
    _orderSubscription?.cancel();
    _currentUserId = userId;

    _orderSubscription = _firestoreService
        .watchUserOrders(userId)
        .listen(
          (updatedOrders) {
            print(
              '🔍 OrderProvider: Received ${updatedOrders.length} orders from listener',
            );
            _orders = updatedOrders;
            notifyListeners();
          },
          onError: (error) {
            print('❌ Error listening to orders: $error');
          },
        );
  }

  // ✅ Stop listening
  void stopListening() {
    _orderSubscription?.cancel();
    _orderSubscription = null;
    _currentUserId = null;
  }
}
