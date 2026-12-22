import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/features/booking/presentation/widget/booking_section_header.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// "عدد الأشخاص" + عداد (− [2 أشخاص] +).
class GuestsCounter extends StatelessWidget {
  const GuestsCounter({
    super.key,
    required this.value,
    required this.canIncrement,
    required this.canDecrement,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int value;
  final bool canIncrement;
  final bool canDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BookingSectionHeader(icon: AppIcons.people, title: 'عدد الأشخاص'),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _RoundButton(
              icon: Icons.remove_rounded,
              onTap: canDecrement ? onDecrement : null,
            ),
            const SizedBox(width: 10),
            Container(
              width: 130,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.55),
                borderRadius: AppRadius.pillAll,
                border: Border.all(color: AppColors.divider),
              ),
              child: Text(
                '$value ${value == 1 ? 'شخص' : 'أشخاص'}',
                textAlign: TextAlign.center,
                style: AppTextStyles.title,
              ),
            ),
            const SizedBox(width: 10),
            _RoundButton(
              icon: Icons.add_rounded,
              onTap: canIncrement ? onIncrement : null,
            ),
          ],
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: enabled ? AppColors.surface : AppColors.surfaceDark,
          border: Border.all(color: AppColors.divider),
        ),
        child: Icon(
          icon,
          size: 22,
          color: enabled ? AppColors.primary : AppColors.textSecondary,
        ),
      ),
    );
  }
}
