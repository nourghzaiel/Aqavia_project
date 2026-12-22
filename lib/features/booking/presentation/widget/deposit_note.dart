import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/price_helper.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// ملاحظة العربون (درع + نص).
class DepositNote extends StatelessWidget {
  const DepositNote({super.key, required this.amount});

  final double amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: AppRadius.mdAll,
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_user_outlined, color: AppColors.primary, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'مطلوب عربون بسيط بقيمة ${formatPrice(amount)} لتأكيد حجزك.',
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }
}
