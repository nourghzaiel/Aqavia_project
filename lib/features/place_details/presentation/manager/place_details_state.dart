import 'package:equatable/equatable.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حالة شاشة تفاصيل المكان (ViewModel state).
class PlaceDetailsState extends Equatable {
  const PlaceDetailsState({
    this.status = ViewStatus.initial,
    this.place,
    this.errorMessage,
  });

  final ViewStatus status;
  final Place? place;
  final String? errorMessage;

  PlaceDetailsState copyWith({
    ViewStatus? status,
    Place? place,
    String? errorMessage,
  }) => PlaceDetailsState(
    status: status ?? this.status,
    place: place ?? this.place,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [status, place, errorMessage];
}
