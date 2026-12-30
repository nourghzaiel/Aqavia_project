import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/features/filters/presentation/manager/filters_cubit.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_state.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - زر الفلتر الدائري (مع عداد الفلاتر المفعّلة)
class FilterButton extends StatelessWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FiltersCubit, FiltersState>(
      builder: (context, state) => Badge(
        isLabelVisible: state.filter.activeCount > 0,
        label: Text('${state.filter.activeCount}'),
        child: IconButton(
          tooltip: 'الفلاتر',
          onPressed: () {},
          icon: const Icon(Icons.tune),
        ),
      ),
    );
  }
}
