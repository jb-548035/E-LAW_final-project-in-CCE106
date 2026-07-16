import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import '../../widgets/order/order_card.dart';
import '../../models/order_model.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedStatus = 'all';
  List<OrderModel> _filteredOrders = [];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) return;

      final index = _tabController.index;
      setState(() {
        switch (index) {
          case 0:
            _selectedStatus = 'all';
            break;
          case 1:
            _selectedStatus = 'pending';
            break;
          case 2:
            _selectedStatus = 'ready_for_pickup';
            break;
          case 3:
            _selectedStatus = 'completed';
            break;
          case 4:
            _selectedStatus = 'cancelled';
            break;
        }
      });
      _filterOrdersByStatus();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOrders();
    });
  }

  @override
  void dispose() {
    // Stop listening when screen is disposed
    final orderProvider = context.read<OrderProvider>();
    orderProvider.stopListening();

    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadOrders() async {
    final orderProvider = context.read<OrderProvider>();
    final authProvider = context.read<AuthProvider>();

    final userId = authProvider.user?.uid;
    print('🔍 OrderHistory: Loading orders for userId: $userId');

    if (userId == null || userId.isEmpty) {
      print('⚠️ OrderHistory: User not logged in!');
      return;
    }

    await orderProvider.loadOrders(userId: userId, status: null);

    print('📦 OrderHistory: Found ${orderProvider.orders.length} orders');

    _filterOrdersByStatus();
  }

  void _filterOrdersByStatus() {
    final orderProvider = context.read<OrderProvider>();
    print(
      '📦 OrderHistory: Filtering ${orderProvider.orders.length} orders by status: $_selectedStatus',
    );

    setState(() {
      if (_selectedStatus == 'all') {
        _filteredOrders = List.from(orderProvider.orders);
      } else {
        _filteredOrders = orderProvider.orders
            .where((order) => order.status == _selectedStatus)
            .toList();
      }
    });

    print('📦 OrderHistory: Filtered to ${_filteredOrders.length} orders');
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();

    // Re-filter when orders change (from provider)
    if (orderProvider.orders.isNotEmpty) {
      _filterOrdersByStatus();
    } else {
      if (_filteredOrders.isNotEmpty) {
        setState(() {
          _filteredOrders = [];
        });
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.orderHistory,
          style: const TextStyle(color: AppColors.primaryDark),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: AppColors.primaryBrown,
          unselectedLabelColor: AppColors.textLight,
          indicatorColor: AppColors.primaryBrown,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Pending'),
            Tab(text: 'Ready'),
            Tab(text: 'Completed'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _loadOrders,
        child: orderProvider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : _filteredOrders.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 64,
                      color: AppColors.primaryLight,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No orders found',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _selectedStatus == 'all'
                          ? 'Your orders will appear here'
                          : 'No ${_getStatusDisplayName(_selectedStatus)} orders',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Start Shopping'),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _filteredOrders.length,
                itemBuilder: (context, index) {
                  final order = _filteredOrders[index];
                  return OrderCard(
                    order: order,
                    onTap: () {
                      // Navigate to order detail
                    },
                  );
                },
              ),
      ),
    );
  }

  String _getStatusDisplayName(String status) {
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
        return status.replaceAll('_', ' ');
    }
  }
}
