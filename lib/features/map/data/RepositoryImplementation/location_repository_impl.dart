import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'package:hawalayk/features/map/data/data_source/location_data_source.dart';

class LocationRepositoryImpl implements LocationRepository {
  LocationRepositoryImpl(this._dataSource);

  // ignore: unused_field
  final LocationDataSource _dataSource;
}
