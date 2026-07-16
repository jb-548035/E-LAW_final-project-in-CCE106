import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/firestore_service.dart';
import '../../models/order_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/loyalty_provider.dart';
import '../../providers/order_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();
  bool _isLoading = false;
  bool _useLoyaltyPoints = false;
  double _loyaltyDiscount = 0;
  double _finalTotal = 0; // ← Tracks post-discount total for display

  @override
  void initState() {
    super.initState();
    // Initialize finalTotal from cart on first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _finalTotal = context.read<CartProvider>().totalAmount;
    });
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _updateTotals(bool useLoyalty, double cartTotal) {
    setState(() {
      _useLoyaltyPoints = useLoyalty;
      if (useLoyalty) {
        _loyaltyDiscount = cartTotal * 0.20;
        _finalTotal = cartTotal - _loyaltyDiscount;
      } else {
        _loyaltyDiscount = 0;
        _finalTotal = cartTotal;
      }
    });
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final authProvider = context.read<AuthProvider>();
      final cartProvider = context.read<CartProvider>();
      final loyaltyProvider = context.read<LoyaltyProvider>();
      final orderProvider = context.read<OrderProvider>();
      final firestoreService = FirestoreService();

      final user = authProvider.user!;
      final cartItems = cartProvider.items;
      final cartTotal = cartProvider.totalAmount;

      // Apply loyalty discount if selected
      double totalAmount = cartTotal;
      if (_useLoyaltyPoints && user.loyaltyPoints >= 100) {
        _loyaltyDiscount = cartTotal * 0.20;
        totalAmount = cartTotal - _loyaltyDiscount;
      }

      // Calculate points earned (1 point per ₱200 of original cart total)
      final pointsEarned = (cartTotal / 200).floor();

      // ── ATOMIC STOCK DEDUCTION ──────────────────────────────────────────
      final Map<String, int> quantities = {
        for (final item in cartItems) item.productId: item.quantity,
      };
      await firestoreService.deductStock(quantities);

      // ── REDEEM LOYALTY POINTS BEFORE CREATING ORDER ─────────────────────
      if (_useLoyaltyPoints && user.loyaltyPoints >= 100) {
        final redeemed = await loyaltyProvider.redeemPoints(
          userId: user.uid,
          pointsToRedeem: 100,
          description: 'Redeemed 100 points for 20% discount on order',
        );
        if (!redeemed) {
          // Points redemption failed — proceed without discount
          totalAmount = cartTotal;
          _loyaltyDiscount = 0;
        }
      }

      // ── CREATE ORDER via OrderProvider ──────────────────────────────────
      final order = await orderProvider.createOrder(
        userId: user.uid, // ← This should be the authenticated user's UID
        userName: user.fullName,
        items: cartItems,
        totalAmount: totalAmount,
        loyaltyPointsEarned: pointsEarned,
        pickupStore: AppStrings.storeName,
        pickupLocation: AppStrings.storeAddress,
        notes: _notesController.text.isNotEmpty ? _notesController.text : null,
      );

      if (order == null) {
        throw Exception(orderProvider.error ?? 'Failed to create order.');
      }

      // ── ADD EARNED POINTS ───────────────────────────────────────────────
      if (pointsEarned > 0) {
        await loyaltyProvider.addEarnedPoints(
          userId: user.uid,
          orderId: order.id,
          points: pointsEarned,
          totalSpent: cartTotal,
        );
      }

      // ── CLEAR CART ──────────────────────────────────────────────────────
      cartProvider.clearCart();

      setState(() => _isLoading = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  '🎉 Order Placed Successfully!',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Order #${order.id.substring(order.id.length - 6)}',
                  style: const TextStyle(fontSize: 12),
                ),
                if (pointsEarned > 0)
                  Text(
                    'You earned $pointsEarned loyalty points!',
                    style: const TextStyle(fontSize: 12),
                  ),
              ],
            ),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 4),
          ),
        );

        Navigator.pop(context); // Back to cart
        Navigator.pop(context); // Back to home
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to place order: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user!;
    final cartTotal = cartProvider.totalAmount;

    // Keep _finalTotal in sync when cart changes
    if (!_useLoyaltyPoints && _finalTotal != cartTotal) {
      _finalTotal = cartTotal;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Order Summary ────────────────────────────────────────────
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order Summary',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      ...cartProvider.items.map((item) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  '${item.quantity}x ${item.productName}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                '₱${item.subtotal.toStringAsFixed(0)}',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        );
                      }),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subtotal',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          Text(
                            '₱${cartTotal.toStringAsFixed(0)}',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                      if (_useLoyaltyPoints && _loyaltyDiscount > 0) ...[
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Loyalty Discount (20%)',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: AppColors.success),
                            ),
                            Text(
                              '-₱${_loyaltyDiscount.toStringAsFixed(0)}',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: AppColors.success,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                        const Divider(),
                      ],
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.total,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          // ✅ Shows _finalTotal (post-discount), not raw cartTotal
                          Text(
                            '₱${_finalTotal.toStringAsFixed(0)}',
                            style: Theme.of(context).textTheme.displayMedium
                                ?.copyWith(
                                  color: AppColors.primaryBrown,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ── Pickup Info ──────────────────────────────────────────────
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.store_outlined,
                            color: AppColors.primaryBrown,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Pickup Location',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.storeName,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.storeAddress,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Store Hours: ${AppStrings.storeHours}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ── Loyalty Points ───────────────────────────────────────────
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.stars_outlined,
                            color: AppColors.primaryGold,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Loyalty Points',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryGold.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              '${user.loyaltyPoints} pts',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryBrown,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Checkbox(
                            value: _useLoyaltyPoints,
                            onChanged: user.loyaltyPoints >= 100
                                ? (value) {
                                    _updateTotals(value ?? false, cartTotal);
                                  }
                                : null,
                          ),
                          Expanded(
                            child: Text(
                              user.loyaltyPoints >= 100
                                  ? 'Redeem 100 points for 20% discount'
                                  : 'Need 100 points to redeem (${100 - user.loyaltyPoints} more needed)',
                              style: TextStyle(
                                color: user.loyaltyPoints >= 100
                                    ? AppColors.textPrimary
                                    : AppColors.textLight,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (_useLoyaltyPoints)
                        Padding(
                          padding: const EdgeInsets.only(left: 12, top: 4),
                          child: Text(
                            'Points after redemption: ${user.loyaltyPoints - 100}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ── Points to Earn ───────────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.success.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.stars, color: AppColors.success, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'You\'ll earn ${(cartTotal / 200).floor()} points from this order',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ── Notes ────────────────────────────────────────────────────
              Text(
                'Order Notes (Optional)',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Any special instructions?',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ── Place Order ──────────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _placeOrder,
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primaryWhite,
                          ),
                        )
                      : Text(
                          'Place Order — ₱${_finalTotal.toStringAsFixed(0)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
