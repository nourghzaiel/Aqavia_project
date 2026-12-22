import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/features/booking/presentation/widget/booking_section_header.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// "اختر الوقت" + شبكة أوقات (3 بالسطر). غير المتاح بيظهر معطّل، والمختار بعلامة ✓.
class TimeSlotsGrid extends StatelessWidget {
  const TimeSlotsGrid({
    super.key,
    required this.slots,
    required this.availableSlots,
    required this.selected,
    required this.onSelected,
  });

  /// كل أوقات اليوم
  final List<String> slots;

  /// المتاح منها فقط
  final List<String> availableSlots;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BookingSectionHeader(icon: AppIcons.clock, title: 'اختر الوقت'),
        const SizedBox(height: 12),
        if (availableSlots.isEmpty)
          Text(
            'ما في أوقات متاحة بهاد اليوم، اختر يوم تاني.',
            style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
          )
        else
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.5,
            children: [
              for (final slot in slots)
                _SlotChip(
                  label: formatTime12(slot),
                  selected: slot == selected,
                  enabled: availableSlots.contains(slot),
                  onTap: () => onSelected(slot),
                ),
            ],
          ),
      ],
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip({
    required this.label,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = selected && enabled;
    final Color fg;
    if (!enabled) {
      fg = AppColors.textSecondary.withValues(alpha: 0.45);
    } else if (selected) {
      fg = AppColors.white;
    } else {
      fg = AppColors.textPrimary;
    }

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.white.withValues(alpha: 0.55),
          borderRadius: AppRadius.pillAll,
          border: Border.all(
            color: active ? AppColors.primary : AppColors.divider,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
                decoration: enabled ? null : TextDecoration.lineThrough,
              ),
            ),
            if (active) ...[
              const SizedBox(width: 6),
              const CircleAvatar(
                radius: 9,
                backgroundColor: AppColors.white,
                child: Icon(AppIcons.check, size: 13, color: AppColors.primary),
              ),
            ],
          ],
        ),
        ),
      ),
    );
  }
}
