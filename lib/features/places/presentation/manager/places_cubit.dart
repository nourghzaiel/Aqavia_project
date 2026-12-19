import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'places_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - تحميل الأماكن وتوفيرها لباقي الفيتشرز (الخريطة، البحث، التفاصيل)
class PlacesCubit extends Cubit<PlacesState> {
  PlacesCubit(this._repository) : super(const PlacesState());

  final PlacesRepository _repository;

  Future<void> loadPlaces() async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.getPlaces();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (places) =>
          emit(state.copyWith(status: ViewStatus.success, places: places)),
    );
  }
}
