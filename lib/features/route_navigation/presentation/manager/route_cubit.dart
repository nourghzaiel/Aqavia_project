import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/route_navigation/data/Repository/route_repository.dart';
import 'route_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 3 — المسارات والتنقل
/// - تحديد الوجهة وموقع البداية
/// - تغيير الوجهة / إلغاء المسار
/// - حالات: تحميل، فشل، لا يوجد مسار، لا يوجد إنترنت
///
/// الاستخدام (من أي شاشة):
///   `context.read<RouteCubit>().showRouteTo(destination: place, origin: userLocation);`
class RouteCubit extends Cubit<RouteState> {
  RouteCubit(this._repository) : super(const RouteState());

  final RouteRepository _repository;

  /// رقم الطلب الحالي. إذا المستخدم غيّر الوجهة أو لغى المسار والطلب القديم
  /// لسا ما رجع، منتجاهل نتيجتو (ما بدنا مسار قديم يرجع يظهر فوق الجديد).
  int _requestId = 0;

  /// ارسم مسار من [origin] (موقع المستخدم) إلى [destination].
  /// إذا [origin] null (الموقع غير معروف) منعرض خطأ بدل ما نطلب مسار.
  /// استدعاؤها لوجهة جديدة = تحديث المسار.
  Future<void> showRouteTo({
    required Place destination,
    required LatLng? origin,
  }) async {
    if (origin == null) {
      _requestId++; // بنلغي أي طلب قديم
      emit(
        RouteState(
          status: ViewStatus.failure,
          destination: destination,
          failure: const LocationFailure(
            'لازم نعرف موقعك حتى نرسم المسار، فعّل الموقع وجرّب مرة ثانية',
          ),
        ),
      );
      return;
    }
    await _fetch(destination, origin);
  }

  /// إعادة المحاولة لنفس الوجهة (بعد فشل). [origin] اختياري إذا بدنا موقع أحدث.
  Future<void> retry({LatLng? origin}) async {
    final destination = state.destination;
    final start = origin ?? state.origin;
    if (destination == null) return;
    await showRouteTo(destination: destination, origin: start);
  }

  /// إلغاء المسار ومسح كل شي (بيرجع للحالة الأولية)
  void cancelRoute() {
    _requestId++;
    emit(const RouteState());
  }

  Future<void> _fetch(Place destination, LatLng origin) async {
    final id = ++_requestId;

    emit(
      RouteState(
        status: ViewStatus.loading,
        destination: destination,
        origin: origin,
      ),
    );

    final result = await _repository.getRoute(
      from: origin,
      to: LatLng(destination.lat, destination.lng),
    );

    // الطلب تغيّر أو انلغى أو الـ Cubit انسكّر أثناء الانتظار
    if (id != _requestId || isClosed) return;

    result.fold(
      (failure) => emit(
        RouteState(
          status: ViewStatus.failure,
          destination: destination,
          origin: origin,
          failure: failure,
        ),
      ),
      (route) => emit(
        RouteState(
          status: ViewStatus.success,
          destination: destination,
          origin: origin,
          route: route,
        ),
      ),
    );
  }
}
