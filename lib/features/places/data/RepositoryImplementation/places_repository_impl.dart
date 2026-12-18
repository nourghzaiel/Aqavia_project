import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'package:hawalayk/features/places/data/data_source/places_local_data_source.dart';

class PlacesRepositoryImpl implements PlacesRepository {
  PlacesRepositoryImpl(this._dataSource);

  final PlacesLocalDataSource _dataSource;

  @override
  Future<Result<List<Place>>> getAllPlaces() async {
    try {
      return Success(await _dataSource.getPlaces());
    } catch (_) {
      return const Failed(CacheFailure());
    }
  }

  @override
  Future<Result<Place>> getPlaceById(String id) async {
    try {
      final places = await _dataSource.getPlaces();
      for (final p in places) {
        if (p.id == id) return Success(p);
      }
      return const Failed(CacheFailure('المكان غير موجود'));
    } catch (_) {
      return const Failed(CacheFailure());
    }
  }
}
