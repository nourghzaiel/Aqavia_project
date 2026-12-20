import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_constants.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// ذكر مصدر الخريطة (إلزامي حسب سياسة OpenStreetMap) + رابط صفحة الترخيص.
class MapAttribution extends StatelessWidget {
  const MapAttribution({super.key});

  static final Uri _copyrightUri =
      Uri.parse('https://www.openstreetmap.org/copyright');

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(_copyrightUri, mode: LaunchMode.externalApplication),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.background.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          AppConstants.osmAttribution,
          style: AppTextStyles.caption.copyWith(fontSize: 10),
        ),
      ),
    );
  }
}
