import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
abstract class RouteRepository {
  /// مسار بين نقطتين. الفشل بيرجع كـ Failure:
  /// NoInternetFailure / NoRouteFailure / ServerFailure
  Future<Result<RouteInfo>> getRoute({
    required LatLng from,
    required LatLng to,
  });
}
