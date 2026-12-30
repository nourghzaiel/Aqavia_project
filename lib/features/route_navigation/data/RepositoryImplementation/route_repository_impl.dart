import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/features/route_navigation/data/Repository/route_repository.dart';
import 'package:hawalayk/features/route_navigation/data/data_source/routing_remote_data_source.dart';
import 'package:hawalayk/features/route_navigation/data/data_source/user_position_data_source.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_failure.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';

class RouteRepositoryImpl implements RouteRepository {
  RouteRepositoryImpl(this._dataSource, this._positionDataSource);

  final RoutingRemoteDataSource _dataSource;
  final UserPositionDataSource _positionDataSource;

  @override
  Stream<LatLng> watchUserPosition() => _positionDataSource.watchPosition();

  @override
  Future<Result<RouteInfo>> getRoute({
    required LatLng from,
    required LatLng to,
  }) async {
    try {
      final route = await _dataSource.fetchRoute(from: from, to: to);
      return Success(route);
    } on RouteNoConnectionException {
      return const Failed<RouteInfo>(NoInternetFailure());
    } on RouteNotFoundException {
      return const Failed<RouteInfo>(NoRouteFailure());
    } on RouteServerException {
      return const Failed<RouteInfo>(ServerFailure());
    } catch (_) {
      // أي شي غير متوقع (مثلاً شكل رد غير مفهوم)
      return const Failed<RouteInfo>(UnknownFailure());
    }
  }
}
