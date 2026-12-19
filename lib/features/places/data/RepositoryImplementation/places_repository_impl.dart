import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/menu_item.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'package:hawalayk/features/places/data/data_source/places_local_data_source.dart';

class PlacesRepositoryImpl implements PlacesRepository {
  PlacesRepositoryImpl(this._dataSource);

  final PlacesLocalDataSource _dataSource;

  @override
  Future<Result<List<Place>>> getPlaces() async {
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
      return Success(places.firstWhere((place) => place.id == id));
    } catch (_) {
      return const Failed(CacheFailure('تعذّر العثور على المكان'));
    }
  }

  @override
  Future<Result<List<MenuItem>>> getMenu(String placeId) async {
    try {
      final items = await _dataSource.getMenuItems();
      return Success(items.where((item) => item.placeId == placeId).toList());
    } catch (_) {
      return const Failed(CacheFailure());
    }
  }

  @override
  Future<Result<List<Place>>> searchPlaces(String query) async {
    try {
      final places = await _dataSource.getPlaces();
      final text = query.trim().toLowerCase();
      return Success(
        places
            .where((place) => place.name.toLowerCase().contains(text))
            .toList(),
      );
    } catch (_) {
      return const Failed(CacheFailure());
    }
  }
}
