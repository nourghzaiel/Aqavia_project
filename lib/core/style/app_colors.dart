import 'package:flutter/material.dart';

/// الألوان الأساسية (مأخوذة من التصميم: عنابي + بيج + ذهبي)
abstract class AppColors {
  // الأساسي
  static const Color primary = Color(0xFF7A0F2E); // عنابي
  static const Color primaryDark = Color(0xFF5C0A22);
  static const Color primaryLight = Color(0xFFA32A4B);

  // الذهبي (للمطاعم + الخطوط الزخرفية)
  static const Color gold = Color(0xFFC69B6D);
  static const Color goldLight = Color(0xFFE6CBA8);

  // الخلفيات
  static const Color background = Color(0xFFFBF1E8); // بيج فاتح
  static const Color surface = Color(0xFFF5E6DB); // كروت / chips
  static const Color surfaceDark = Color(0xFFEBD5C6);
  static const Color white = Colors.white;

  // النصوص
  static const Color textPrimary = Color(0xFF3A2A2A);
  static const Color textSecondary = Color(0xFF7D6B66);
  static const Color textOnPrimary = Colors.white;

  // حالات
  static const Color star = Color(0xFFF2A33A);
  static const Color success = Color(0xFF2E8B3E); // "مفتوح الآن"
  static const Color error = Color(0xFFB3261E);
  static const Color divider = Color(0xFFE6D3C5);

  // ألوان الماركرز على الخريطة
  static const Color cafePin = primary;
  static const Color restaurantPin = gold;

  /// نقطة موقع المستخدم (أزرق مميز عن دبابيس الكافيهات والمطاعم)
  static const Color userLocation = Color(0xFF2F80ED);
}
