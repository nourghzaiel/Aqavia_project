import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
abstract class RouteRepository {
  /// مسار بين نقطتين. الأخطاء بترجع كـ Failed:
  /// [NoInternetFailure] / [NoRouteFailure] / [ServerFailure] / [UnknownFailure]
  Future<Result<RouteInfo>> getRoute({required LatLng from, required LatLng to});

  /// موقع المستخدم المباشر (بيوصل موقع جديد كل ما تحرك). بنستخدمو بس لما يكون في مسار.
  Stream<LatLng> watchUserPosition();
}
