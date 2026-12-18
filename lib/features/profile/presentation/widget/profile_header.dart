import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// رأس الملف الشخصي: خلفية عنابية منحنية + صورة (حرف أول) + اسم + هاتف + زر التعديل
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.phone,
    required this.onEdit,
    required this.onChangePhoto,
    this.avatarPath,
  });

  final String name;
  final String phone;

  /// مسار الصورة المحفوظة محلياً (null = نعرض أول حرف من الاسم)
  final String? avatarPath;
  final VoidCallback onEdit;
  final VoidCallback onChangePhoto;

  static const double _avatarSize = 112;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final bgHeight = top + 130;
    // أخفض نقطة بمنحنى الخلفية: مركز الصورة بيقعد عليها
    final edge = bgHeight * 0.95;

    return Column(
      children: [
        SizedBox(
          height: edge + _avatarSize / 2,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: bgHeight,
                child: const CustomPaint(painter: _HeaderPainter()),
              ),
              Positioned(
                top: top + 14,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    'حسابي',
                    style: AppTextStyles.h2.copyWith(
                      color: AppColors.white,
                      fontSize: 22,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: edge - _avatarSize / 2,
                left: 0,
                right: 0,
                child: Center(
                  child: _Avatar(
                    name: name,
                    avatarPath: avatarPath,
                    onChangePhoto: onChangePhoto,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            name,
            style: AppTextStyles.h1.copyWith(fontSize: 24),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (phone.isNotEmpty) ...[
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(AppIcons.phone, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 6),
              Text(
                phone,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
                textDirection: TextDirection.ltr,
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        _EditButton(onTap: onEdit),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.name,
    required this.avatarPath,
    required this.onChangePhoto,
  });

  final String name;
  final String? avatarPath;
  final VoidCallback onChangePhoto;

  @override
  Widget build(BuildContext context) {
    final initial =
        name.isEmpty ? '؟' : String.fromCharCodes(name.runes.take(1));
    final path = avatarPath;
    final hasImage = path != null && File(path).existsSync();

    return SizedBox(
      width: ProfileHeader._avatarSize,
      height: ProfileHeader._avatarSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.background,
                border: Border.all(color: AppColors.gold, width: 3),
                boxShadow: AppShadows.soft,
              ),
              child: CircleAvatar(
                backgroundColor: AppColors.surface,
                backgroundImage: hasImage ? FileImage(File(path!)) : null,
                child: hasImage
                    ? null
                    : Text(
                        initial,
                        style: AppTextStyles.h1.copyWith(fontSize: 44),
                      ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 4,
            child: GestureDetector(
              onTap: onChangePhoto,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child: const Icon(
                  Icons.photo_camera_rounded,
                  size: 17,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditButton extends StatelessWidget {
  const _EditButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryLight, AppColors.primaryDark],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gold, width: 1.5),
        boxShadow: AppShadows.small,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.edit_rounded, size: 16, color: AppColors.white),
                const SizedBox(width: 8),
                Text(
                  'تعديل الملف الشخصي',
                  style: AppTextStyles.button.copyWith(fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// الخلفية العنابية المنحنية مع خطوط ذهبية
class _HeaderPainter extends CustomPainter {
  const _HeaderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final fill = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.78)
      ..quadraticBezierTo(w * 0.5, h * 1.12, 0, h * 0.78)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Offset.zero & size),
    );

    final gold = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    // خط ذهبي على حافة الخلفية
    final edge = Path()
      ..moveTo(0, h * 0.78)
      ..quadraticBezierTo(w * 0.5, h * 1.12, w, h * 0.78);
    canvas.drawPath(edge, gold);

    // خط ذهبي ثاني أعلى منها (زخرفة)
    final inner = Path()
      ..moveTo(0, h * 0.64)
      ..quadraticBezierTo(w * 0.5, h * 0.98, w, h * 0.64);
    canvas.drawPath(inner, gold..strokeWidth = 1.5);
  }

  @override
  bool shouldRepaint(covariant _HeaderPainter old) => false;
}
