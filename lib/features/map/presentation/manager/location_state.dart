import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// حالة موقع المستخدم.
/// - [status]: loading أثناء التحديد، success إذا تحدد، failure إذا تعذّر
/// - [userLocation]: آخر موقع معروف (بيضل محفوظ حتى لو فشل تحديث لاحق)
/// - [issue]: سبب الفشل (للبانر بالخريطة)
class LocationState extends Equatable {
  const LocationState({
    this.status = ViewStatus.initial,
    this.userLocation,
    this.issue = LocationIssue.none,
    this.message,
  });

  final ViewStatus status;
  final LatLng? userLocation;
  final LocationIssue issue;
  final String? message;

  bool get isLocating => status == ViewStatus.loading;
  bool get hasLocation => userLocation != null;
  bool get hasIssue => issue != LocationIssue.none;

  LocationState copyWith({
    ViewStatus? status,
    LatLng? userLocation,
    LocationIssue? issue,
    String? message,
  }) {
    return LocationState(
      status: status ?? this.status,
      userLocation: userLocation ?? this.userLocation,
      issue: issue ?? this.issue,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, userLocation, issue, message];
}
