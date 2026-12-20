import 'package:flutter/material.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_shapes.dart';

/// كرت بيج فاتح بإطار ذهبي رفيع (مستخدم بالإحصائيات وأقسام البروفايل)
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF5),
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: AppColors.goldLight),
        boxShadow: AppShadows.small,
      ),
      child: child,
    );
  }
}
