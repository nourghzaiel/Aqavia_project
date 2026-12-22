import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/func/price_helper.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// ملخص الحجز + مبلغ العربون. بيُستخدم بشاشات الحجز والدفع والتأكيد.
/// [time] بصيغة "HH:mm"؛ إذا null بيعرض "اختر الوقت".
class BookingSummaryCard extends StatelessWidget {
  const BookingSummaryCard({
    super.key,
    required this.placeName,
    required this.date,
    required this.time,
    required this.guests,
    required this.depositAmount,
    this.title = 'ملخص الحجز',
    this.depositLabel = 'العربون المطلوب',
  });

  final String placeName;
  final DateTime date;
  final String? time;
  final int guests;
  final double depositAmount;
  final String title;
  final String depositLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: AppDecorations.card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.h2),
          AppSpacing.gapMd,
          _SummaryRow(icon: AppIcons.pin, label: 'المكان', value: placeName),
          _SummaryRow(
            icon: AppIcons.calendar,
            label: 'التاريخ',
            value: formatDate(date),
          ),
          _SummaryRow(
            icon: AppIcons.clock,
            label: 'الوقت',
            value: time == null ? 'اختر الوقت' : formatTime12(time!),
          ),
          _SummaryRow(
            icon: AppIcons.people,
            label: 'عدد الأشخاص',
            value: '$guests',
          ),
          const Divider(height: AppSpacing.lg, color: AppColors.divider),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(depositLabel, style: AppTextStyles.title),
              Text(formatPrice(depositAmount), style: AppTextStyles.price),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          AppSpacing.gapSm,
          Text(label, style: AppTextStyles.caption),
          AppSpacing.gapMd,
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
