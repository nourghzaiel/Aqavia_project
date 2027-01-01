import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/route_navigation/data/Repository/route_repository.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_progress.dart';
import 'route_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 3 — المسارات والتنقل
/// - تحديد الوجهة وموقع البداية
/// - تغيير الوجهة / إلغاء المسار
/// - متابعة حركة المستخدم: المسار بيقصر كل ما تقدّم، وبيتعاد حسابو إذا ابتعد عن الطريق
/// - حالات: تحميل، فشل، لا يوجد مسار، لا يوجد إنترنت، وصلت
///
/// الاستخدام (من أي شاشة):
///   RouteCubit.showRouteTo(destination: place, origin: userLocation)
class RouteCubit extends Cubit<RouteState> {
  RouteCubit(
    this._repository, {
    Duration minRerouteGap = const Duration(seconds: 10),
  })  : _minRerouteGap = minRerouteGap,
        super(const RouteState());

  final RouteRepository _repository;

  /// أقل فترة بين حسابين جداد للمسار (حتى ما نضغط على سيرفر OSRM)
  final Duration _minRerouteGap;

  /// إذا ابتعد المستخدم عن المسار أكتر من هالمسافة (متر) منحسب مسار جديد من مكانو
  static const double _offRouteMeters = 60;

  /// إذا صار أقرب من هالمسافة (متر) للوجهة منعتبرو وصل
  static const double _arrivalMeters = 30;

  /// رقم الطلب الحالي. إذا المستخدم غيّر الوجهة أو لغى المسار والطلب القديم
  /// لسا ما رجع، منتجاهل نتيجتو (ما بدنا مسار قديم يرجع يظهر فوق الجديد).
  int _requestId = 0;

  StreamSubscription<LatLng>? _positionSub;

  /// المسار الأصلي كما رجع من OSRM (بنقص منو بس للعرض)
  RouteInfo? _baseRoute;

  /// آخر نقطة وصلها المستخدم على المسار الأصلي (ما منرجع لورا)
  int _progressIndex = 0;

  DateTime? _lastFetchAt;
  bool _rerouting = false;

  /// ارسم مسار من [origin] (موقع المستخدم) إلى [destination].
  /// إذا [origin] null (الموقع غير معروف) منعرض خطأ بدل ما نطلب مسار.
  /// استدعاؤها لوجهة جديدة = تحديث المسار.
  Future<void> showRouteTo({
    required Place destination,
    required LatLng? origin,
  }) async {
    if (origin == null) {
      _requestId++; // بنلغي أي طلب قديم
      _stopTracking();
      _baseRoute = null;
      emit(
        RouteState(
          status: ViewStatus.failure,
          destination: destination,
          failure: const LocationFailure(
            'لازم نعرف موقعك حتى نرسم المسار، فعّل الموقع وجرّب مرة ثانية',
          ),
          fitTick: state.fitTick,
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

  /// إلغاء المسار ومسح كل شي (بيرجع للحالة الأولية) ووقف متابعة الموقع
  void cancelRoute() {
    _requestId++;
    _stopTracking();
    _baseRoute = null;
    _progressIndex = 0;
    _rerouting = false;
    emit(RouteState(fitTick: state.fitTick));
  }

  /// [silent] = إعادة حساب المسار أثناء السير: بدون شاشة تحميل،
  /// وإذا فشل منضل على المسار القديم بدل ما نعرض خطأ.
  Future<void> _fetch(
    Place destination,
    LatLng origin, {
    bool silent = false,
  }) async {
    final id = ++_requestId;
    _lastFetchAt = DateTime.now();

    if (!silent) {
      _stopTracking();
      _baseRoute = null;
      _progressIndex = 0;
      _rerouting = false;
      emit(
        RouteState(
          status: ViewStatus.loading,
          destination: destination,
          origin: origin,
          fitTick: state.fitTick,
        ),
      );
    }

    final result = await _repository.getRoute(
      from: origin,
      to: LatLng(destination.lat, destination.lng),
    );

    // الطلب تغيّر أو انلغى أو الـ Cubit انسكّر أثناء الانتظار
    if (id != _requestId || isClosed) return;

    result.fold(
      (failure) {
        _rerouting = false;
        if (silent) return;
        emit(
          RouteState(
            status: ViewStatus.failure,
            destination: destination,
            origin: origin,
            failure: failure,
            fitTick: state.fitTick,
          ),
        );
      },
      (route) {
        _rerouting = false;
        _baseRoute = route;
        _progressIndex = 0;
        emit(
          RouteState(
            status: ViewStatus.success,
            destination: destination,
            origin: origin,
            route: route,
            livePosition: silent ? state.livePosition : null,
            // الكاميرا بتكبّر على المسار بس لما المستخدم يبدأ مسار، مو عند إعادة الحساب
            fitTick: silent ? state.fitTick : state.fitTick + 1,
          ),
        );
        if (!silent) _startTracking();
      },
    );
  }

  void _startTracking() {
    _stopTracking();
    _positionSub = _repository.watchUserPosition().listen(
          _onPosition,
          // إذا تعطّل تتبع الموقع (صلاحية/GPS) بيضل المسار ظاهر بدون ما يتحرك
          onError: (Object _) => _stopTracking(),
          cancelOnError: true,
        );
  }

  void _stopTracking() {
    _positionSub?.cancel();
    _positionSub = null;
  }

  /// كل ما وصل موقع جديد للمستخدم
  void _onPosition(LatLng position) {
    final base = _baseRoute;
    final destination = state.destination;
    if (isClosed ||
        base == null ||
        destination == null ||
        state.status != ViewStatus.success) {
      return;
    }

    // 1) وصل للوجهة؟
    final destinationPoint = LatLng(destination.lat, destination.lng);
    if (distanceBetween(position, destinationPoint) <= _arrivalMeters) {
      _stopTracking();
      emit(
        RouteState(
          status: ViewStatus.success,
          destination: destination,
          origin: state.origin,
          route: RouteInfo(
            points: [position, destinationPoint],
            distanceMeters: 0,
            durationSeconds: 0,
          ),
          livePosition: position,
          arrived: true,
          fitTick: state.fitTick,
        ),
      );
      return;
    }

    // 2) وين صار على المسار؟
    final progress = RouteProgress.compute(
      base: base,
      position: position,
      fromIndex: _progressIndex,
    );

    // 3) ابتعد عن الطريق: منحرّك المؤشر ومنطلب مسار جديد من مكانو
    if (progress.offRouteMeters > _offRouteMeters) {
      emit(state.copyWith(livePosition: position));
      _rerouteIfNeeded(destination, position);
      return;
    }

    // 4) ماشي على المسار: منقصّ الجزء يلي قطعو ومنحدّث المسافة والزمن
    _progressIndex = progress.index;
    emit(state.copyWith(livePosition: position, route: progress.remaining));
  }

  void _rerouteIfNeeded(Place destination, LatLng from) {
    if (_rerouting) return;
    final last = _lastFetchAt;
    if (last != null && DateTime.now().difference(last) < _minRerouteGap) {
      return;
    }
    _rerouting = true;
    unawaited(_fetch(destination, from, silent: true));
  }

  @override
  Future<void> close() {
    _stopTracking();
    return super.close();
  }
}
