import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// حالة المسار (ViewModel state).
/// - [status]: initial = ما في مسار، loading = عم نجيب المسار،
///   success = المسار جاهز، failure = فشل ([failure] فيها السبب)
/// - [destination]: الوجهة المختارة (بتضل موجودة حتى لو فشل الطلب عشان إعادة المحاولة)
/// - [origin]: نقطة البداية يلي انطلب منها المسار
/// - [route]: نتيجة المسار (null إلا إذا success)
class RouteState extends Equatable {
  const RouteState({
    this.status = ViewStatus.initial,
    this.destination,
    this.origin,
    this.route,
    this.failure,
  });

  final ViewStatus status;
  final Place? destination;
  final LatLng? origin;
  final RouteInfo? route;
  final Failure? failure;

  bool get isLoading => status == ViewStatus.loading;
  bool get hasRoute => status == ViewStatus.success && route != null;
  bool get hasFailure => status == ViewStatus.failure;

  /// هل المسار الحالي (أو قيد الجلب) هو لهالمكان بالذات؟
  bool isRoutingTo(Place place) =>
      destination?.id == place.id && (isLoading || hasRoute);

  RouteState copyWith({
    ViewStatus? status,
    Place? destination,
    LatLng? origin,
    RouteInfo? route,
    Failure? failure,
  }) {
    return RouteState(
      status: status ?? this.status,
      destination: destination ?? this.destination,
      origin: origin ?? this.origin,
      route: route ?? this.route,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [status, destination, origin, route, failure];
}
