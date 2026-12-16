import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'place_details_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// TODO:
/// - تحميل مكان حسب placeId
/// - حالات التحميل/الخطأ
class PlaceDetailsCubit extends Cubit<PlaceDetailsState> {
  PlaceDetailsCubit(this._repository) : super(const PlaceDetailsState());

  // ignore: unused_field
  final PlacesRepository _repository;
}
