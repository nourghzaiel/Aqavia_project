import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/model/menu_item.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'menu_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// - تحميل أصناف مكان وتجميعها حسب التصنيف (من PlacesRepository تبع العضو 4)
/// - اختيار التصنيف الحالي
class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._repository) : super(const MenuState());

  final PlacesRepository _repository;

  /// ترتيب عرض التصنيفات المعروفة؛ أي تصنيف تاني بيجي بعدهم بالترتيب الأبجدي
  static const List<String> _categoryOrder = ['food', 'drink', 'dessert'];

  Future<void> load(String placeId) async {
    emit(state.copyWith(status: ViewStatus.loading));

    final menuResult = await _repository.getMenu(placeId);
    // الاسم للعنوان بس: إذا فشل بنكمل بدونو
    final placeResult = await _repository.getPlaceById(placeId);
    final place = placeResult.fold<Place?>((_) => null, (p) => p);

    menuResult.fold(
      (failure) => emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (items) {
        final categories = categoriesOf(items);
        emit(
          state.copyWith(
            status: ViewStatus.success,
            placeName: place?.name,
            placeImage: place != null && place.images.isNotEmpty
                ? place.images.first
                : null,
            items: items,
            categories: categories,
            selectedCategory: categories.isEmpty ? null : categories.first,
          ),
        );
      },
    );
  }

  void selectCategory(String category) {
    if (!state.categories.contains(category)) return;
    emit(state.copyWith(selectedCategory: category));
  }

  /// التصنيفات الموجودة بالأصناف، مرتبة (طعام، مشروبات، حلويات، ثم الباقي)
  static List<String> categoriesOf(List<MenuItem> items) {
    final found = items.map((item) => item.category).toSet().toList();
    int rank(String c) {
      final i = _categoryOrder.indexOf(c);
      return i == -1 ? _categoryOrder.length : i;
    }

    found.sort((a, b) {
      final byRank = rank(a).compareTo(rank(b));
      return byRank != 0 ? byRank : a.compareTo(b);
    });
    return found;
  }
}
