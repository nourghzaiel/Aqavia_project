import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'place_details_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// - تحميل مكان حسب placeId (من PlacesRepository تبع العضو 4)
/// - حالات التحميل/الخطأ
class PlaceDetailsCubit extends Cubit<PlaceDetailsState> {
  PlaceDetailsCubit(this._repository) : super(const PlaceDetailsState());

  final PlacesRepository _repository;

  Future<void> load(String placeId) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.getPlaceById(placeId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (place) => emit(state.copyWith(status: ViewStatus.success, place: place)),
    );
  }
}
