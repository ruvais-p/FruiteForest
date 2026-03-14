import 'package:flutter/material.dart';
import 'package:fruiteforest/common/theme/colors/colors.dart';
import 'package:fruiteforest/feature/history_page/model/history_item_model.dart';
import 'package:fruiteforest/feature/homepage/model/activity_category_model.dart';

class HistoryItemCard extends StatelessWidget {
  final HistoryItem item;

  const HistoryItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.black, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Category badge
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _getCategoryColor(item.category),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Text(
                item.category[0].toUpperCase() + item.category.substring(1),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Duration and date
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item.formattedDuration,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(item.createdAt),
                style: Theme.of(
                  context,
                ).textTheme.labelMedium?.copyWith(color: AppColors.gray),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    try {
      // Parse the string category to ActivityCategory enum
      final activityCategory = ActivityCategory.values.firstWhere(
        (e) => e.name.toLowerCase() == category.toLowerCase(),
      );
      return activityCategory.color;
    } catch (e) {
      // Fallback color if category doesn't match
      return AppColors.gray.withValues(alpha: 0.3);
    }
  }

  String _formatDate(DateTime date) {
    // Format as DD/MM/YYYY to match the image
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}
