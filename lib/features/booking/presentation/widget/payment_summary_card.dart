import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/func/price_helper.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/app_network_image.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// كرت ملخص الدفع: صورة المكان + (الاسم، التاريخ، الوقت، الضيوف) | مبلغ العربون.
class PaymentSummaryCard extends StatelessWidget {
  const PaymentSummaryCard({
    super.key,
    required this.placeName,
    required this.imageUrl,
    required this.date,
    required this.time,
    required this.guests,
    required this.depositAmount,
  });

  final String placeName;
  final String imageUrl;
  final DateTime date;
  final String time;
  final int guests;
  final double depositAmount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.6),
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: AppColors.divider),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            AppNetworkImage(
              url: imageUrl,
              width: 78,
              height: 98,
              borderRadius: AppRadius.smAll,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    placeName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.title.copyWith(fontSize: 17),
                  ),
                  const SizedBox(height: 6),
                  _Line(Icons.calendar_month_rounded, formatDate(date)),
                  _Line(Icons.access_time_rounded, formatTime12(time)),
                  _Line(
                    Icons.people_alt_outlined,
                    '$guests ${guests == 1 ? 'ضيف' : 'ضيوف'}',
                  ),
                ],
              ),
            ),
            const VerticalDivider(width: 20, color: AppColors.divider),
            SizedBox(
              width: 86,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('مبلغ العربون', style: AppTextStyles.caption),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      formatPrice(depositAmount),
                      style: AppTextStyles.price.copyWith(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption,
            ),
          ),
        ],
      ),
    );
  }
}
