import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'search_state.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - البحث باسم المطعم/الكافيه
/// - حالة: لا توجد نتائج
/// - تحديث النتائج عند الكتابة (debounce)
class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchState());

  final PlacesRepository _repository;

  void search(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      emit(const SearchState());
      return;
    }
    emit(state.copyWith(status: ViewStatus.loading, query: trimmed));
    final result = _repository.searchPlaces(trimmed);
    result.fold(
      (_) => emit(SearchState(status: ViewStatus.failure, query: trimmed)),
      (places) => emit(
        SearchState(
          status: ViewStatus.success,
          query: trimmed,
          results: places,
        ),
      ),
    );
  }

  void clear() => emit(const SearchState());
}
