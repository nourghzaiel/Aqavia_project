import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/features/booking/presentation/widget/booking_section_header.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// "اختر التاريخ" + قرص بالتاريخ المختار بيفتح منتقي التاريخ (ضمن الأيام المتاحة).
class DatePickerSection extends StatelessWidget {
  const DatePickerSection({
    super.key,
    required this.days,
    required this.selected,
    required this.onSelected,
  });

  final List<DateTime> days;
  final DateTime selected;
  final ValueChanged<DateTime> onSelected;

  Future<void> _pick(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selected,
      firstDate: days.first,
      lastDate: days.last,
      helpText: 'اختر تاريخ الحجز',
      confirmText: 'تأكيد',
      cancelText: 'إلغاء',
    );
    if (picked != null) onSelected(dateOnly(picked));
  }

  @override
  Widget build(BuildContext context) {
    return BookingSectionHeader(
      icon: AppIcons.calendar,
      title: 'اختر التاريخ',
      trailing: GestureDetector(
        onTap: () => _pick(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadius.pillAll,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  formatDateShort(selected),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(AppIcons.expand, size: 22, color: AppColors.textPrimary),
            ],
          ),
        ),
      ),
    );
  }
}
