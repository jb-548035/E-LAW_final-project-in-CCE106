import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class OrderStatusBadge extends StatelessWidget {
  final String status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color getColor() {
      switch (status) {
        case 'pending':
          return AppColors.warning;
        case 'ready_for_pickup':
          return Colors.blue;
        case 'completed':
          return AppColors.success;
        case 'cancelled':
          return AppColors.error;
        default:
          return AppColors.textLight;
      }
    }

    String getLabel() {
      switch (status) {
        case 'pending':
          return AppStrings.pending;
        case 'ready_for_pickup':
          return 'Ready for Pickup';
        case 'completed':
          return AppStrings.completed;
        case 'cancelled':
          return AppStrings.cancelled;
        default:
          return status;
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: getColor().withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: getColor().withOpacity(0.3)),
      ),
      child: Text(
        getLabel(),
        style: TextStyle(
          color: getColor(),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
