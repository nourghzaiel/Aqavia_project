import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/widget/primary_button.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// الشريط السفلي الثابت: زر "احجز طاولة الآن".
class PlaceActions extends StatelessWidget {
  const PlaceActions({super.key, required this.onBook});

  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.md,
        ),
        child: PrimaryButton(
          label: 'احجز طاولة الآن',
          showArrow: true,
          onPressed: onBook,
        ),
      ),
    );
  }
}
