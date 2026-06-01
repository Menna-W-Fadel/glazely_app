import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';

class FilteringTab extends StatelessWidget {
  final String text;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const FilteringTab({
    required this.text,
    this.icon,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: isSelected
              ? AppColors.primaryColor
              : AppColors.filterBG,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                color: isSelected
                    ? AppColors.whiteColor
                    : AppColors.greyText,
                size: 20,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              text,
              style: TextStyle(
                color: isSelected
                    ? AppColors.whiteColor
                    : AppColors.greyText,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}