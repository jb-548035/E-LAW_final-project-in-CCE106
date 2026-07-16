import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/loyalty_provider.dart';
import '../../widgets/loyalty/loyalty_points_card.dart';
import '../../widgets/loyalty/loyalty_history_item.dart';

class LoyaltyScreen extends StatefulWidget {
  const LoyaltyScreen({super.key});

  @override
  State<LoyaltyScreen> createState() => _LoyaltyScreenState();
}

class _LoyaltyScreenState extends State<LoyaltyScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadLoyaltyData();
    });
  }

  Future<void> _loadLoyaltyData() async {
    final authProvider = context.read<AuthProvider>();
    final loyaltyProvider = context.read<LoyaltyProvider>();

    if (authProvider.user != null) {
      await loyaltyProvider.loadLoyaltyData(
        authProvider.user!.uid,
        authProvider.user!,
      );
    }
  }

  Future<void> _redeemPoints() async {
    final authProvider = context.read<AuthProvider>();
    final loyaltyProvider = context.read<LoyaltyProvider>();

    if (loyaltyProvider.currentPoints < 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You need at least 100 points to redeem'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Redeem Points'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'You are about to redeem 100 points for a 20% discount on your next purchase.',
            ),
            const SizedBox(height: 8),
            Text(
              'Current balance: ${loyaltyProvider.currentPoints} points',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              'After redemption: ${loyaltyProvider.currentPoints - 100} points',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Redeem',
              style: TextStyle(color: AppColors.success),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await loyaltyProvider.redeemPoints(
        userId: authProvider.user!.uid,
        pointsToRedeem: 100,
        description: 'Redeemed 100 points for 20% discount coupon',
      );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🎉 Points redeemed successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
        await _loadLoyaltyData();
      } else if (!success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loyaltyProvider.error ?? 'Failed to redeem points'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final loyaltyProvider = context.watch<LoyaltyProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Loyalty Program',
          style: TextStyle(color: AppColors.primaryDark),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _loadLoyaltyData,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Points Card
              LoyaltyPointsCard(
                points: loyaltyProvider.currentPoints,
                userName: authProvider.user?.fullName ?? 'User',
                onRedeem: _redeemPoints,
              ),
              const SizedBox(height: 24),

              // Points Info
              Row(
                children: [
                  _buildInfoCard(
                    icon: Icons.attach_money,
                    label: 'Earning Rate',
                    value: '1 pt / P200',
                    color: AppColors.success,
                  ),
                  const SizedBox(width: 12),
                  _buildInfoCard(
                    icon: Icons.discount_outlined,
                    label: 'Redemption',
                    value: '100 pts = 20% off',
                    color: AppColors.primaryGold,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // History Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Points History',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    '${loyaltyProvider.transactions.length} entries',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // History List
              if (loyaltyProvider.isLoading) ...[
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator(),
                  ),
                ),
              ] else if (loyaltyProvider.transactions.isEmpty) ...[
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(
                          Icons.history,
                          size: 64,
                          color: AppColors.primaryLight,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No transactions yet',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Start shopping to earn points!',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                ...loyaltyProvider.transactions.map(
                  (transaction) => LoyaltyHistoryItem(transaction: transaction),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.1),
                radius: 20,
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: Theme.of(context).textTheme.bodySmall),
                    Text(
                      value,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
