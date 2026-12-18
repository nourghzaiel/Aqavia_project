import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// نقطة موقع المستخدم: دائرة زرقاء بحدود بيضاء + هالة بتنبض.
/// استخدموها داخل Marker بـ width/height = [UserLocationMarker.size].
class UserLocationMarker extends StatefulWidget {
  const UserLocationMarker({super.key});

  static const double size = 64;

  @override
  State<UserLocationMarker> createState() => _UserLocationMarkerState();
}

class _UserLocationMarkerState extends State<UserLocationMarker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: UserLocationMarker.size,
      height: UserLocationMarker.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // الهالة النابضة
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final t = _controller.value;
              return Container(
                width: 22 + (UserLocationMarker.size - 22) * t,
                height: 22 + (UserLocationMarker.size - 22) * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.userLocation.withValues(alpha: 0.28 * (1 - t)),
                ),
              );
            },
          ),
          // النقطة الأساسية
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: AppColors.userLocation,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
