import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class PlacesState extends Equatable {
  const PlacesState({
    this.status = ViewStatus.initial,
    this.places = const [],
    this.errorMessage,
  });

  final ViewStatus status;
  final List<Place> places;
  final String? errorMessage;

  PlacesState copyWith({
    ViewStatus? status,
    List<Place>? places,
    String? errorMessage,
  }) => PlacesState(
    status: status ?? this.status,
    places: places ?? this.places,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [status, places, errorMessage];
}
