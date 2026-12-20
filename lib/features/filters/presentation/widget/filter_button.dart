import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/circle_icon_button.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_cubit.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_state.dart';
import 'package:hawalayk/features/filters/presentation/widget/filters_sheet.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - زر الفلتر الدائري (مع عداد الفلاتر المفعّلة)
class FilterButton extends StatelessWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FiltersCubit, FiltersState>(
      // نعيد بناء الزر فقط عندما يتغير عدد الفلاتر المفعّلة
      buildWhen: (previous, current) =>
          previous.activeCount != current.activeCount,
      builder: (context, state) {
        final count = state.activeCount;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            CircleIconButton(
              icon: AppIcons.filter,
              onTap: () => FiltersSheet.show(context),
            ),
            // العدّاد: يظهر فقط إذا كان هناك فلتر مفعّل
            if (count > 0)
              PositionedDirectional(
                top: -4,
                end: -4,
                child: IgnorePointer(
                  child: Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.background, width: 2),
                    ),
                    child: Text(
                      '$count',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
