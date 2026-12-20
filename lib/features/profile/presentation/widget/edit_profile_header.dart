import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// رأس شاشة تعديل الملف الشخصي: خلفية عنابية بموجة + عنوان + رجوع + صورة بزر كاميرا
class EditProfileHeader extends StatelessWidget {
  const EditProfileHeader({
    super.key,
    required this.name,
    required this.imagePath,
    required this.onChangePhoto,
  });

  final String name;

  /// مسار الصورة (المختارة حديثاً أو المحفوظة). null = نعرض أول حرف من الاسم
  final String? imagePath;
  final VoidCallback onChangePhoto;

  static const double _avatarSize = 116;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final bgHeight = top + 160;
    // أخفض نقطة بخط الموجة (منتصفها)؛ الصورة بتبدأ منها تقريباً (تحت الخط)
    final curveBottom = bgHeight * 0.8;
    final avatarTop = curveBottom - 12;

    return SizedBox(
      height: avatarTop + _avatarSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: bgHeight,
            child: const CustomPaint(painter: _TopWavePainter()),
          ),
          Positioned(
            top: top + 16,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'تعديل الملف الشخصي',
                style: AppTextStyles.h2.copyWith(
                  color: AppColors.white,
                  fontSize: 22,
                ),
              ),
            ),
          ),
          PositionedDirectional(
            start: 4,
            top: top + 8,
            child: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(AppIcons.back, color: AppColors.white, size: 22),
            ),
          ),
          Positioned(
            top: avatarTop,
            left: 0,
            right: 0,
            child: Center(
              child: _EditAvatar(
                name: name,
                imagePath: imagePath,
                onChangePhoto: onChangePhoto,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditAvatar extends StatelessWidget {
  const _EditAvatar({
    required this.name,
    required this.imagePath,
    required this.onChangePhoto,
  });

  final String name;
  final String? imagePath;
  final VoidCallback onChangePhoto;

  @override
  Widget build(BuildContext context) {
    final initial =
        name.isEmpty ? '؟' : String.fromCharCodes(name.runes.take(1));
    final path = imagePath;
    final hasImage = path != null && File(path).existsSync();

    return SizedBox(
      width: EditProfileHeader._avatarSize,
      height: EditProfileHeader._avatarSize,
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
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child: const Icon(
                  Icons.photo_camera_rounded,
                  size: 18,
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

/// موجة عنابية أسفل الشاشة (زخرفة)
class EditProfileBottomWave extends StatelessWidget {
  const EditProfileBottomWave({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 90,
      width: double.infinity,
      child: CustomPaint(painter: _BottomWavePainter()),
    );
  }
}

class _TopWavePainter extends CustomPainter {
  const _TopWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final fill = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h * 0.72)
      ..cubicTo(w * 0.75, h * 0.55, w * 0.45, h * 1.05, 0, h * 0.82)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primaryLight],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(Offset.zero & size),
    );

    final gold = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    // خط ذهبي على الحافة
    canvas.drawPath(
      Path()
        ..moveTo(w, h * 0.72)
        ..cubicTo(w * 0.75, h * 0.55, w * 0.45, h * 1.05, 0, h * 0.82),
      gold,
    );

    // خط ذهبي رفيع ثاني (زخرفة): مبعّد عن الخط الأساسي ومن تحت العنوان
    canvas.drawPath(
      Path()
        ..moveTo(w, h * 0.60)
        ..cubicTo(w * 0.75, h * 0.43, w * 0.45, h * 0.93, 0, h * 0.70),
      Paint()
        ..color = AppColors.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(covariant _TopWavePainter oldDelegate) => false;
}

class _BottomWavePainter extends CustomPainter {
  const _BottomWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final edge = Path()
      ..moveTo(0, h * 0.55)
      ..cubicTo(w * 0.3, h * 0.15, w * 0.6, h * 0.95, w, h * 0.35);

    final fill = Path.from(edge)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = const LinearGradient(
          colors: [AppColors.primaryLight, AppColors.primaryDark],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      edge,
      Paint()
        ..color = AppColors.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _BottomWavePainter oldDelegate) => false;
}