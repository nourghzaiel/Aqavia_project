import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'package:hawalayk/features/places/data/data_source/places_local_data_source.dart';
import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/place.dart';

class PlacesRepositoryImpl implements PlacesRepository {
  PlacesRepositoryImpl(this._dataSource);

  // ignore: unused_field
  final PlacesLocalDataSource _dataSource;

  @override
  Future<Result<List<Place>>> getPlaces() async =>
      const Success<List<Place>>([]);

  @override
  Future<Result<Place>> getPlaceById(String id) async =>
      const Failed<Place>(CacheFailure());

  @override
  Result<List<Place>> searchPlaces(String query) =>
      const Success<List<Place>>([]);
}
