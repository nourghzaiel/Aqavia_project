import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/favorites/data/Repository/favorites_repository.dart';
import 'favorites_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - toggle(placeId) + isFavorite
/// - تحديث حالة الزر بكل الشاشات
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repository) : super(const FavoritesState());

  // ignore: unused_field
  final FavoritesRepository _repository;
}
