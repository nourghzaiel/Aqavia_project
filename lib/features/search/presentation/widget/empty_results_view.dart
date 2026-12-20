import 'package:flutter/material.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - حالة 'ما في نتائج'
class EmptyResultsView extends StatelessWidget {
  const EmptyResultsView({super.key, required this.query});

  /// نص البحث الذي لم يطابق أي مكان (تمرّره SearchView)
  final String query;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          const Icon(AppIcons.search, color: AppColors.primary),
          AppSpacing.gapMd,
          Expanded(
            child: Text(
              'لم نجد مكاناً مطابقاً لـ «$query»',
              style: AppTextStyles.title,
            ),
          ),
        ],
      ),
    );
  }
}
