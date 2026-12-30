import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'location_state.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - طلب الصلاحية وتحديد الموقع
/// - حالات: مرفوض / تعذر التحديد / ناجح
class LocationCubit extends Cubit<LocationState> {
  LocationCubit(this._repository) : super(const LocationState());

  final LocationRepository _repository;

  Future<void> fetchLocation() async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _repository.getCurrentPosition();
    result.fold(
      (failure) {
        final issue = failure is LocationFailure
            ? failure.issue
            : LocationIssue.unknown;
        emit(
          LocationState(
            status: ViewStatus.failure,
            issue: issue,
            message: failure.message,
          ),
        );
      },
      (position) => emit(
        LocationState(status: ViewStatus.success, userLocation: position),
      ),
    );
  }

  void dismissIssue() => emit(
    LocationState(status: state.status, userLocation: state.userLocation),
  );

  Future<void> openSettings() async {
    await _repository.openSettings();
  }
}
