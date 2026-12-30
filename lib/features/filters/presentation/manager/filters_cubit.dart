import 'package:flutter_bloc/flutter_bloc.dart';
import 'filters_state.dart';
import 'package:hawalayk/features/filters/data/model/place_filter.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - مصدر الحقيقة للفلاتر (تغيير/مسح)
/// - ربط النتائج المفلترة بالخريطة (تحديث Markers) بالتنسيق مع العضو 2
class FiltersCubit extends Cubit<FiltersState> {
  FiltersCubit() : super(const FiltersState());

  void setFilter(PlaceFilter filter) => emit(state.copyWith(filter: filter));
  void clearFilters() => emit(const FiltersState());
}
