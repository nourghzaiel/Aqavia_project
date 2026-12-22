import 'package:equatable/equatable.dart';

import 'package:hawalayk/core/model/menu_item.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حالة شاشة المينيو (ViewModel state). المينيو للعرض فقط.
class MenuState extends Equatable {
  const MenuState({
    this.status = ViewStatus.initial,
    this.placeName,
    this.placeImage,
    this.items = const [],
    this.categories = const [],
    this.selectedCategory,
    this.errorMessage,
  });

  final ViewStatus status;
  final String? placeName;

  /// أول صورة للمكان (خلفية الهيدر)
  final String? placeImage;

  /// كل أصناف المكان
  final List<MenuItem> items;

  /// التصنيفات الموجودة فعلاً بالمينيو (مرتبة)
  final List<String> categories;
  final String? selectedCategory;
  final String? errorMessage;

  /// أصناف التصنيف المختار
  List<MenuItem> get visibleItems => [
    for (final item in items)
      if (item.category == selectedCategory) item,
  ];

  MenuState copyWith({
    ViewStatus? status,
    String? placeName,
    String? placeImage,
    List<MenuItem>? items,
    List<String>? categories,
    String? selectedCategory,
    String? errorMessage,
  }) => MenuState(
    status: status ?? this.status,
    placeName: placeName ?? this.placeName,
    placeImage: placeImage ?? this.placeImage,
    items: items ?? this.items,
    categories: categories ?? this.categories,
    selectedCategory: selectedCategory ?? this.selectedCategory,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [
    status,
    placeName,
    placeImage,
    items,
    categories,
    selectedCategory,
    errorMessage,
  ];
}
