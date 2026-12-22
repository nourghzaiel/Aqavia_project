import 'package:flutter/material.dart';

import 'package:hawalayk/core/widget/info_chip.dart';
import 'package:hawalayk/features/menu/presentation/menu_category_label.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// تابات التصنيفات (أقراص بأيقونات، شريط أفقي قابل للتمرير).
class MenuCategoryTabs extends StatelessWidget {
  const MenuCategoryTabs({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  final List<String> categories;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          return InfoChip(
            label: menuCategoryLabel(category),
            icon: menuCategoryIcon(category),
            selected: category == selected,
            onTap: () => onSelected(category),
          );
        },
      ),
    );
  }
}
