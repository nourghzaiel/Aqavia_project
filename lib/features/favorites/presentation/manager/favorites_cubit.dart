import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/favorites/data/Repository/favorites_repository.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository)
      : super(FavoritesState(ids: _repository.getFavoriteIds()));

  final FavoritesRepository _repository;

  Future<void> toggle(String placeId) async {
    emit(FavoritesState(ids: await _repository.toggle(placeId)));
  }
}
