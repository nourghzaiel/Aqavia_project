import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/filters/data/model/place_filter.dart';

import 'filters_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - مصدر الحقيقة للفلاتر (تغيير/مسح)
/// - ربط النتائج المفلترة بالخريطة (تحديث Markers) بالتنسيق مع العضو 2
///
/// ملاحظة للفريق: هذا الـ Cubit مسجَّل عاماً (registerLazySingleton)،
/// فالفلاتر تبقى كما هي عند التنقل بين الشاشات.
class FiltersCubit extends Cubit<FiltersState> {
  FiltersCubit() : super(const FiltersState());

  /// تغيير الفلاتر (يستدعيها زر "تطبيق" في FiltersSheet بعد اختيار المستخدم)
  void updateFilter(PlaceFilter filter) {
    emit(state.copyWith(filter: filter));
  }

  /// مسح كل الفلاتر (زر "مسح")
  void clearFilters() {
    emit(state.copyWith(filter: const PlaceFilter()));
  }

  // TODO(العضو 2): ربط الفلاتر بالخريطة اتفاق(تحديث Markers):
  // يجب الاتفاق لان
  //  1) الأماكن من PlacesCubit.state.places، والفلاتر من
  //     FiltersCubit.state.filter. الخريطة تعيد الرسم عند تغيّر أحدهما
}
