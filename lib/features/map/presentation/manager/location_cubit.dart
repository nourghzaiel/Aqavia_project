import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'location_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - طلب الصلاحية وتحديد الموقع
/// - حالات: مرفوض / تعذر التحديد / ناجح
class LocationCubit extends Cubit<LocationState> {
  LocationCubit(this._repository) : super(const LocationState());

  // ignore: unused_field
  final LocationRepository _repository;
}
