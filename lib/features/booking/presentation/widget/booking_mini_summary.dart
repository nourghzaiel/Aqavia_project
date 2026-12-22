import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/func/price_helper.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/app_network_image.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// ملخص الحجز المختصر (صورة + حجز طاولة + تاريخ • وقت + العربون).
/// بيُستخدم بشاشتي الحجز والدفع. [time] null = "اختر الوقت".
class BookingMiniSummary extends StatelessWidget {
  const BookingMiniSummary({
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
  final String? time;
  final int guests;
  final double depositAmount;

  @override
  Widget build(BuildContext context) {
    final when = time == null
        ? '${formatDateShort(date)} • اختر الوقت'
        : '${formatDateShort(date)} • ${formatTime12(time!)}';

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          AppNetworkImage(
            url: imageUrl,
            width: 64,
            height: 64,
            borderRadius: AppRadius.smAll,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('حجز طاولة • $placeName',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.title),
                const SizedBox(height: 2),
                Text(when, style: AppTextStyles.caption),
                Text('$guests ${guests == 1 ? 'شخص' : 'أشخاص'}',
                    style: AppTextStyles.caption),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(formatPrice(depositAmount), style: AppTextStyles.price),
              Text('(عربون)', style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
