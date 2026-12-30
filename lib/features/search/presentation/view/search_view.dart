import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/features/search/presentation/manager/search_cubit.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// تاب البحث بالشريط السفلي
/// TODO:
/// - واجهة البحث + عرض النتائج
/// - التعامل مع عدم وجود نتائج
class SearchView extends StatelessWidget {
  const SearchView({super.key, this.showResults = true, this.onPlaceSelected});

  final bool showResults;
  final ValueChanged<Place>? onPlaceSelected;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(
        hintText: 'ابحث عن مطعم أو كافيه',
        prefixIcon: Icon(Icons.search),
      ),
      onChanged: context.read<SearchCubit>().search,
    );
  }
}
