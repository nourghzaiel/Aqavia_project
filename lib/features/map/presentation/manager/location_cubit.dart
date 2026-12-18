import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';
import 'location_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// - بيطلب الصلاحية وبيحدد الموقع
/// - الحالات: loading / success / failure (مع سبب: مرفوض، GPS مطفي، تعذّر التحديد)
class LocationCubit extends Cubit<LocationState> {
  LocationCubit(this._repository) : super(const LocationState());

  final LocationRepository _repository;

  /// تحديد موقع المستخدم (بيطلب الصلاحية إذا لازم). آمن للاستدعاء أكتر من مرة.
  Future<void> fetchLocation() async {
    if (state.isLocating) return;

    emit(state.copyWith(status: ViewStatus.loading, issue: LocationIssue.none));

    final result = await _repository.getCurrentLocation();
    if (isClosed) return;

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ViewStatus.failure,
          issue: failure is LocationIssueFailure
              ? failure.issue
              : LocationIssue.unavailable,
          message: failure.message,
        ),
      ),
      (location) => emit(
        state.copyWith(
          status: ViewStatus.success,
          userLocation: location,
          issue: LocationIssue.none,
        ),
      ),
    );
  }

  /// فتح الإعدادات المناسبة حسب سبب المشكلة
  Future<void> openSettings() {
    return state.issue == LocationIssue.serviceDisabled
        ? _repository.openLocationSettings()
        : _repository.openAppSettings();
  }

  /// إخفاء البانر (المستخدم بيقدر يعيد المحاولة بزر موقعي)
  void dismissIssue() {
    emit(state.copyWith(issue: LocationIssue.none));
  }
}
