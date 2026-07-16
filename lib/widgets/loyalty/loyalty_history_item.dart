import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/loyalty_model.dart';

class LoyaltyHistoryItem extends StatelessWidget {
  final LoyaltyTransactionModel transaction;

  const LoyaltyHistoryItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isEarned = transaction.type == 'earned';
    final isRedeemed = transaction.type == 'redeemed';
    final isExpired = transaction.type == 'expired';

    Color getColor() {
      if (isEarned) return AppColors.success;
      if (isRedeemed) return AppColors.warning;
      if (isExpired) return AppColors.error;
      return AppColors.textLight;
    }

    IconData getIcon() {
      if (isEarned) return Icons.add_circle_outline;
      if (isRedeemed) return Icons.remove_circle_outline;
      if (isExpired) return Icons.timer_off_outlined;
      return Icons.help_outline;
    }

    String getStatusText() {
      if (isEarned) return 'Earned';
      if (isRedeemed) return 'Redeemed';
      if (isExpired) return 'Expired';
      return 'Unknown';
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: getColor().withOpacity(0.1),
          child: Icon(getIcon(), color: getColor()),
        ),
        title: Text(
          transaction.description,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          '${_formatDate(transaction.createdAt)} • ${getStatusText()}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              transaction.pointsChanged > 0
                  ? '+${transaction.pointsChanged}'
                  : '${transaction.pointsChanged}',
              style: TextStyle(
                color: transaction.pointsChanged > 0
                    ? AppColors.success
                    : AppColors.error,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              'Balance: ${transaction.pointsBalance}',
              style: const TextStyle(fontSize: 12, color: AppColors.textLight),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        if (difference.inMinutes == 0) {
          return 'Just now';
        }
        return '${difference.inMinutes}m ago';
      }
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
