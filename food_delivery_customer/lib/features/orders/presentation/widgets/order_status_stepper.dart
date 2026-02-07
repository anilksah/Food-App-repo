import 'package:flutter/material.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';
import 'package:food_delivery_customer/core/theme/spacing.dart';

class OrderStatusStepper extends StatelessWidget {
  final String currentStatus;
  final List<Map<String, String>> statuses;

  const OrderStatusStepper({
    super.key,
    required this.currentStatus,
    required this.statuses,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(statuses.length, (index) {
        final status = statuses[index];
        final isCompleted = _isStatusCompleted(status['id']!, currentStatus, statuses);
        final isCurrent = status['id'] == currentStatus;
        
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: isCompleted || isCurrent ? AppColors.primary : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  child: isCompleted
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : isCurrent
                          ? Container(
                              margin: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            )
                          : null,
                ),
                if (index < statuses.length - 1)
                  Container(
                    width: 2,
                    height: 40,
                    color: isCompleted ? AppColors.primary : Colors.grey[300],
                  ),
              ],
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    status['title']!,
                    style: TextStyle(
                      fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                      color: isCurrent || isCompleted ? AppColors.textPrimaryLight : Colors.grey,
                    ),
                  ),
                  if (status['subtitle'] != null)
                    Text(
                      status['subtitle']!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  bool _isStatusCompleted(String statusId, String currentStatusId, List<Map<String, String>> statuses) {
    final currentIndex = statuses.indexWhere((s) => s['id'] == currentStatusId);
    final statusIndex = statuses.indexWhere((s) => s['id'] == statusId);
    return statusIndex < currentIndex;
  }
}
