import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'package:hawalayk/features/places/data/data_source/places_local_data_source.dart';

class PlacesRepositoryImpl implements PlacesRepository {
  PlacesRepositoryImpl(this._dataSource);

  // ignore: unused_field
  final PlacesLocalDataSource _dataSource;
}
