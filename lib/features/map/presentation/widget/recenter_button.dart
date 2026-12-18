import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// زر العودة لموقع المستخدم. بيعرض مؤشر تحميل أثناء تحديد الموقع،
/// ولونو بيتحول لرمادي إذا الموقع غير متاح.
class RecenterButton extends StatelessWidget {
  const RecenterButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
    this.hasLocation = true,
  });

  final VoidCallback onPressed;
  final bool isLoading;

  /// false = الموقع غير معروف حالياً (الزر بيحاول يحدده لما ينضغط)
  final bool hasLocation;

  static const double _size = 52;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'العودة إلى موقعي',
      child: GestureDetector(
        onTap: isLoading ? null : onPressed,
        child: Container(
          width: _size,
          height: _size,
          decoration: const BoxDecoration(
            color: AppColors.background,
            shape: BoxShape.circle,
            boxShadow: AppShadows.soft,
          ),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: AppColors.primary,
                    ),
                  )
                : Icon(
                    AppIcons.myLocation,
                    size: 26,
                    color: hasLocation
                        ? AppColors.primary
                        : AppColors.textSecondary,
                  ),
          ),
        ),
      ),
    );
  }
}
