import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/features/map/data/model/location_failures.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class LocationState extends Equatable {
  const LocationState({
    this.status = ViewStatus.initial,
    this.userLocation,
    this.issue,
    this.message,
  });

  final ViewStatus status;
  final LatLng? userLocation;
  final LocationIssue? issue;
  final String? message;

  bool get hasLocation => userLocation != null;
  bool get hasIssue => issue != null;
  bool get isLocating => status == ViewStatus.loading;

  LocationState copyWith({
    ViewStatus? status,
    LatLng? userLocation,
    LocationIssue? issue,
    String? message,
  }) => LocationState(
    status: status ?? this.status,
    userLocation: userLocation,
    issue: issue,
    message: message,
  );

  @override
  List<Object?> get props => [status, userLocation, issue, message];
}
