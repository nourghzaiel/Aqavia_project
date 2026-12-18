import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'search_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - البحث باسم المطعم/الكافيه
/// - حالة: لا توجد نتائج
/// - تحديث النتائج عند الكتابة (debounce)
class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchState());

  // ignore: unused_field
  final PlacesRepository _repository;
}
