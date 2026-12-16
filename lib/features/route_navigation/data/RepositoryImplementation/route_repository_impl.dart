import 'package:hawalayk/features/route_navigation/data/Repository/route_repository.dart';
import 'package:hawalayk/features/route_navigation/data/data_source/routing_remote_data_source.dart';

class RouteRepositoryImpl implements RouteRepository {
  RouteRepositoryImpl(this._dataSource);

  // ignore: unused_field
  final RoutingRemoteDataSource _dataSource;
}
