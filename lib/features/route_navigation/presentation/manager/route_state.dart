import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// حالة المسارات (ViewModel state).
class RouteState extends Equatable {
  const RouteState({
    this.status = ViewStatus.initial,
    this.origin,
    this.destination,
    this.destinationName,
    this.route,
    this.failure,
  });

  final ViewStatus status;

  /// موقع المستخدم (نقطة البداية)
  final LatLng? origin;

  /// المكان المختار (نقطة الوصول) واسمو
  final LatLng? destination;
  final String? destinationName;

  final RouteInfo? route;
  final Failure? failure;

  bool get hasDestination => destination != null;
  bool get isLoading => status == ViewStatus.loading;

  RouteState copyWith({
    ViewStatus? status,
    LatLng? origin,
    RouteInfo? route,
    Failure? failure,
    bool clearRoute = false,
    bool clearFailure = false,
  }) {
    return RouteState(
      status: status ?? this.status,
      origin: origin ?? this.origin,
      destination: destination,
      destinationName: destinationName,
      route: clearRoute ? null : (route ?? this.route),
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  List<Object?> get props => [
        status,
        origin,
        destination,
        destinationName,
        route,
        failure,
      ];
}
