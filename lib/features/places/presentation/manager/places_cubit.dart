import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'places_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// تحميل الأماكن وتوفيرها لباقي الفيتشرز (الخريطة، البحث، التفاصيل).
class PlacesCubit extends Cubit<PlacesState> {
  PlacesCubit(this._repository) : super(const PlacesState());

  final PlacesRepository _repository;

  Future<void> loadPlaces() async {
    if (state.status == ViewStatus.loading) return;
    emit(state.copyWith(status: ViewStatus.loading));

    final result = await _repository.getAllPlaces();
    result.fold(
      (failure) => emit(
        state.copyWith(status: ViewStatus.failure, message: failure.message),
      ),
      (places) => emit(
        state.copyWith(status: ViewStatus.success, places: places),
      ),
    );
  }
}
