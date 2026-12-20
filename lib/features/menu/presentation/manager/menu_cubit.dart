import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'menu_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// TODO:
/// - تحميل أصناف مكان وتجميعها حسب التصنيف
/// - اختيار التصنيف الحالي
class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._repository) : super(const MenuState());

  // ignore: unused_field
  final PlacesRepository _repository;
}
