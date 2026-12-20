import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/route_navigation/data/Repository/route_repository.dart';
import 'package:latlong2/latlong.dart';

import 'route_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 3 — المسارات والتنقل
///
/// الاستخدام من باقي الفريق:
/// - العضو 2: `setUserLocation(latLng)` كل ما انحدد موقع المستخدم
/// - العضو 1/2: `selectDestination(destination: ..., name: ...)` عند الضغط على "الاتجاهات"
/// - أي شاشة: `cancelRoute()` لإلغاء المسار
class RouteCubit extends Cubit<RouteState> {
  RouteCubit(this._repository) : super(const RouteState());

  final RouteRepository _repository;

  /// رقم آخر طلب. لو المستخدم غيّر الوجهة والطلب القديم لسا ما رجع،
  /// بنتجاهل رده حتى ما يرجع يرسم المسار القديم.
  int _requestId = 0;

  /// موقع المستخدم الحالي (نقطة البداية)
  void setUserLocation(LatLng location) {
    if (state.origin == location) return;
    emit(state.copyWith(origin: location));

    // المستخدم اختار وجهة قبل ما ينحدد موقعو، هلأ صار فينا نجيب المسار
    if (state.hasDestination && state.failure is LocationFailure) {
      _loadRoute();
    }
  }

  /// اختيار وجهة جديدة (أو تغيير الوجهة الحالية) وجلب المسار إلها
  Future<void> selectDestination({
    required LatLng destination,
    String? name,
  }) async {
    // نفس الوجهة والمسار جاهز، ما في داعي نعيد الطلب
    if (state.destination == destination && state.route != null) return;

    emit(RouteState(
      origin: state.origin,
      destination: destination,
      destinationName: name,
    ));
    await _loadRoute();
  }

  /// إعادة المحاولة بعد فشل
  Future<void> retry() => _loadRoute();

  /// إلغاء المسار ومسح الوجهة
  void cancelRoute() {
    _requestId++;
    emit(RouteState(origin: state.origin));
  }

  Future<void> _loadRoute() async {
    final origin = state.origin;
    final destination = state.destination;
    if (destination == null) return;

    if (origin == null) {
      emit(state.copyWith(
        status: ViewStatus.failure,
        failure: const LocationFailure(),
        clearRoute: true,
      ));
      return;
    }

    final requestId = ++_requestId;
    emit(state.copyWith(
      status: ViewStatus.loading,
      clearRoute: true,
      clearFailure: true,
    ));

    final result = await _repository.getRoute(from: origin, to: destination);

    // وجهة جديدة أو إلغاء صار أثناء الانتظار
    if (isClosed || requestId != _requestId) return;

    result.fold<void>(
      (failure) => emit(state.copyWith(
        status: ViewStatus.failure,
        failure: failure,
        clearRoute: true,
      )),
      (route) => emit(state.copyWith(
        status: ViewStatus.success,
        route: route,
        clearFailure: true,
      )),
    );
  }
}
