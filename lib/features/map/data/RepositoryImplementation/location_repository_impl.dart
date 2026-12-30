import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'package:hawalayk/features/map/data/data_source/location_data_source.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';

class LocationRepositoryImpl implements LocationRepository {
  LocationRepositoryImpl(this._dataSource);

  final LocationDataSource _dataSource;

  @override
  Future<Result<LatLng>> getCurrentPosition() async {
    try {
      final position = await _dataSource.getCurrentPosition();
      return Success(position);
    } on LocationFailure catch (failure) {
      return Failed(failure);
    } catch (_) {
      return const Failed(LocationFailure(LocationIssue.unknown));
    }
  }

  @override
  Future<Result<bool>> openSettings() async =>
      Success(await _dataSource.openSettings());
}
