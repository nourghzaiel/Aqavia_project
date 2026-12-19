import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/filters/data/model/place_filter.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class FiltersState extends Equatable {
  const FiltersState({
    this.status = ViewStatus.initial,
    this.filter = const PlaceFilter(),
  });

  final ViewStatus status;

  final PlaceFilter filter;

  int get activeCount => filter.activeCount;

  bool get isActive => filter.isActive;

  FiltersState copyWith({ViewStatus? status, PlaceFilter? filter}) =>
      FiltersState(
        status: status ?? this.status,
        filter: filter ?? this.filter,
      );

  @override
  List<Object?> get props => [status, filter];
}
