import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'places_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - تحميل الأماكن وتوفيرها لباقي الفيتشرز (الخريطة، البحث، التفاصيل)
class PlacesCubit extends Cubit<PlacesState> {
  PlacesCubit(this._repository) : super(const PlacesState());

  // ignore: unused_field
  final PlacesRepository _repository;
}
