import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الأماكن (الخريطة والبحث والتفاصيل كلهم بيقرؤوا منها).
class PlacesState extends Equatable {
  const PlacesState({
    this.status = ViewStatus.initial,
    this.places = const [],
    this.message,
  });

  final ViewStatus status;
  final List<Place> places;
  final String? message;

  PlacesState copyWith({
    ViewStatus? status,
    List<Place>? places,
    String? message,
  }) {
    return PlacesState(
      status: status ?? this.status,
      places: places ?? this.places,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, places, message];
}
