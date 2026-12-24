import 'package:hawalayk/features/favorites/data/Repository/favorites_repository.dart';
import 'package:hawalayk/features/favorites/data/data_source/favorites_local_data_source.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._dataSource);

  final FavoritesLocalDataSource _dataSource;

  @override
  List<String> getFavoriteIds() => _dataSource.getFavoriteIds();

  @override
  Future<List<String>> toggle(String placeId) => _dataSource.toggle(placeId);
}
