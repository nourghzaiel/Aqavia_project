import 'package:flutter/material.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/features/profile/presentation/widget/profile_card.dart';

/// قسم بعنوان وصفوف (بيانات الحساب / المدفوعات والحجوزات)
class ProfileSection extends StatelessWidget {
  const ProfileSection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ProfileCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.title.copyWith(fontSize: 17)),
          const SizedBox(height: 4),
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.divider),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// صف داخل القسم: أيقونة + عنوان، وبالطرف الثاني قيمة أو سهم أو ويدجت (مثل Switch)
class ProfileInfoTile extends StatelessWidget {
  const ProfileInfoTile({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.valueLtr = false,
    this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String? value;

  /// للقيم اللاتينية (إيميل/رقم) لتنعرض صح داخل واجهة RTL
  final bool valueLtr;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(width: 12),
            Text(label, style: AppTextStyles.body),
            const SizedBox(width: 12),
            Expanded(
              child: value == null
                  ? const SizedBox.shrink()
                  : Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        value!,
                        style: AppTextStyles.body,
                        textDirection: valueLtr ? TextDirection.ltr : null,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
            ),
            if (trailing != null)
              trailing!
            else if (onTap != null) ...[
              const SizedBox(width: 8),
              const Icon(AppIcons.next, size: 14, color: AppColors.textSecondary),
            ],
          ],
        ),
      ),
    );
  }
}
