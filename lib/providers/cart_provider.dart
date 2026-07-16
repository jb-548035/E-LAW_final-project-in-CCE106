import 'package:flutter/material.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';
import '../core/services/firestore_service.dart';
import '../core/constants/app_strings.dart';

class CartProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<CartItemModel> _items = [];
  bool _isLoading = false;
  String? _error;

  List<CartItemModel> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get itemCount => _items.length;

  double get totalAmount {
    double total = 0;
    for (final item in _items) {
      total += item.subtotal;
    }
    return total;
  }

  int get totalItems {
    int count = 0;
    for (final item in _items) {
      count += item.quantity;
    }
    return count;
  }

  bool get isEmpty => _items.isEmpty;

  // Add item to cart
  void addToCart(
    ProductModel product, {
    int quantity = 1,
    String? selectedColor,
  }) {
    final existingIndex = _items.indexWhere(
      (item) =>
          item.productId == product.id && item.selectedColor == selectedColor,
    );

    if (existingIndex != -1) {
      // Update existing item
      final existingItem = _items[existingIndex];
      final newQuantity = existingItem.quantity + quantity;

      if (newQuantity > product.stockQuantity) {
        _error = 'Not enough stock available. Max: ${product.stockQuantity}';
        notifyListeners();
        return;
      }

      _items[existingIndex] = CartItemModel(
        productId: existingItem.productId,
        productName: existingItem.productName,
        quantity: newQuantity,
        price: existingItem.price,
        subtotal: newQuantity * existingItem.price,
        imageUrl: existingItem.imageUrl,
        selectedColor: existingItem.selectedColor,
        stockQuantity: product.stockQuantity,
      );
    } else {
      // Add new item
      final cartItem = CartItemModel(
        productId: product.id,
        productName: product.name,
        quantity: quantity,
        price: product.price,
        subtotal: quantity * product.price,
        imageUrl: product.images.isNotEmpty ? product.images.first : '',
        selectedColor: selectedColor,
        stockQuantity: product.stockQuantity,
      );
      _items.add(cartItem);
    }

    _error = null;
    notifyListeners();
  }

  // Remove item from cart
  void removeFromCart(String productId, {String? selectedColor}) {
    _items.removeWhere(
      (item) =>
          item.productId == productId && item.selectedColor == selectedColor,
    );
    notifyListeners();
  }

  // Update quantity
  void updateQuantity(String productId, int quantity, {String? selectedColor}) {
    final index = _items.indexWhere(
      (item) =>
          item.productId == productId && item.selectedColor == selectedColor,
    );

    if (index == -1) return;

    final item = _items[index];

    if (quantity <= 0) {
      removeFromCart(productId, selectedColor: selectedColor);
      return;
    }

    if (quantity > item.stockQuantity) {
      _error = 'Not enough stock available. Max: ${item.stockQuantity}';
      notifyListeners();
      return;
    }

    _items[index] = CartItemModel(
      productId: item.productId,
      productName: item.productName,
      quantity: quantity,
      price: item.price,
      subtotal: quantity * item.price,
      imageUrl: item.imageUrl,
      selectedColor: item.selectedColor,
      stockQuantity: item.stockQuantity,
    );

    _error = null;
    notifyListeners();
  }

  // Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // Get item count for a specific product
  int getItemCount(String productId) {
    int count = 0;
    for (final item in _items) {
      if (item.productId == productId) {
        count += item.quantity;
      }
    }
    return count;
  }

  // Check if product is in cart
  bool isInCart(String productId) {
    return _items.any((item) => item.productId == productId);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Calculate loyalty points for current cart
  int calculatePoints() {
    // 1 point per P200 spent
    return (totalAmount / 200).floor();
  }
}
