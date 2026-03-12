import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum StatCardTrend { up, down, neutral }

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.change,
    required this.trend,
    required this.icon,
  });

  final String title;
  final String value;
  final String change;
  final StatCardTrend trend;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final changeColor = trend == StatCardTrend.up
        ? AppColors.accent
        : trend == StatCardTrend.down
            ? AppColors.error
            : AppColors.textSecondary;

    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppRadius.all,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: AppColors.accent, size: 20),
              Row(
                children: [
                  Icon(Icons.trending_up, size: 14, color: changeColor),
                  const SizedBox(width: AppSpacing.space4),
                  Text(
                    change,
                    style: TextStyle(fontSize: 12, color: changeColor),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: AppSpacing.space4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
