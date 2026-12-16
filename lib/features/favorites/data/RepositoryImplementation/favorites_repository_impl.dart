import 'package:hawalayk/features/favorites/data/Repository/favorites_repository.dart';
import 'package:hawalayk/features/favorites/data/data_source/favorites_local_data_source.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(this._dataSource);

  // ignore: unused_field
  final FavoritesLocalDataSource _dataSource;
}
