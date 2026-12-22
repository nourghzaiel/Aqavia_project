import 'package:flutter/material.dart';

/// أسماء التصنيفات بالعربي للعرض (القيم بالـ JSON بالإنكليزي: food, drink, dessert).
/// أي تصنيف جديد غير معروف بيظهر باسمو متل ما هو.
String menuCategoryLabel(String category) {
  switch (category) {
    case 'food':
      return 'الأطباق';
    case 'drink':
      return 'المشروبات';
    case 'dessert':
      return 'الحلويات';
    default:
      return category;
  }
}

/// أيقونة كل تصنيف (للتابات)
IconData menuCategoryIcon(String category) {
  switch (category) {
    case 'food':
      return Icons.restaurant_rounded;
    case 'drink':
      return Icons.local_bar_rounded;
    case 'dessert':
      return Icons.cake_rounded;
    default:
      return Icons.restaurant_menu_rounded;
  }
}
