import 'package:flutter/material.dart';
import 'package:fruiteforest/common/theme/colors/colors.dart';

class SettingsItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color color;

  const SettingsItem({
    super.key,
    required this.title,
    required this.onTap,
    this.color = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 63,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.black, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ),
            Icon(Icons.arrow_forward, color: AppColors.black, size: 30),
          ],
        ),
      ),
    );
  }
}
