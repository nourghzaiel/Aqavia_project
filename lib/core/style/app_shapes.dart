import 'package:flutter/material.dart';

import 'app_colors.dart';

/// الأشكال الأساسية: زوايا دائرية + ظلال ناعمة + أشكال الكروت
abstract class AppRadius {
  static const double sm = 12;
  static const double md = 20;
  static const double lg = 28;
  static const double pill = 100;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));

  /// للـ bottom sheet / الكرت يلي بيطلع من تحت (زوايا علوية كبيرة)
  static const BorderRadius sheetTop = BorderRadius.only(
    topLeft: Radius.circular(lg),
    topRight: Radius.circular(lg),
  );
}

abstract class AppShadows {
  static const List<BoxShadow> soft = [
    BoxShadow(color: Color(0x1F7A0F2E), blurRadius: 18, offset: Offset(0, 6)),
  ];

  static const List<BoxShadow> small = [
    BoxShadow(color: Color(0x1A000000), blurRadius: 8, offset: Offset(0, 2)),
  ];
}

abstract class AppDecorations {
  /// كرت بيج ناعم (متل كروت المنيو والمعلومات بالتصميم)
  static BoxDecoration card({Color color = AppColors.surface}) => BoxDecoration(
        color: color,
        borderRadius: AppRadius.mdAll,
        boxShadow: AppShadows.small,
      );

  /// حاوية بيضاء عائمة (شريط البحث، الأزرار الدائرية)
  static BoxDecoration floating({Color color = AppColors.background}) =>
      BoxDecoration(
        color: color,
        borderRadius: AppRadius.pillAll,
        boxShadow: AppShadows.soft,
      );
}
