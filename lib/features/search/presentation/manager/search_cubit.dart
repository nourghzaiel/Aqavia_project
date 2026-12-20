import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'search_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - البحث باسم المطعم/الكافيه
/// - حالة: لا توجد نتائج
/// - تحديث النتائج عند الكتابة (debounce)
class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchState());

  final PlacesRepository _repository;
  Timer? _debounce;

  void onQueryChanged(String query) {
    _debounce?.cancel();
    final text = query.trim();

    if (text.isEmpty) {
      emit(const SearchState());
      return;
    }

    emit(state.copyWith(query: text, status: ViewStatus.loading));

    _debounce = Timer(const Duration(milliseconds: 300), () => _search(text));
  }

  Future<void> _search(String text) async {
    final result = await _repository.searchPlaces(text);

    if (isClosed || text != state.query) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ViewStatus.failure,
          results: const [],
          errorMessage: failure.message,
        ),
      ),
      (places) =>
          emit(state.copyWith(status: ViewStatus.success, results: places)),
    );
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
