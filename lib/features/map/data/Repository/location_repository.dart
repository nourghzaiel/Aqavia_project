import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/result.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
abstract class LocationRepository {
  /// موقع المستخدم الحالي. بيرجّع Failed(LocationIssueFailure) لما يتعذّر.
  Future<Result<LatLng>> getCurrentLocation();

  Future<void> openAppSettings();
  Future<void> openLocationSettings();
}
