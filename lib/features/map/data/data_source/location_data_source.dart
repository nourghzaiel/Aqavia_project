import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/features/map/data/model/location_failures.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - استخدام Geolocator: checkPermission / requestPermission / getCurrentPosition
/// - التعامل مع رفض الصلاحية وتعذر تحديد الموقع
abstract class LocationDataSource {
  Future<LatLng> getCurrentPosition();
  Future<LatLng?> getLastKnownPosition();
  Future<bool> openSettings();
}

class LocationDataSourceImpl implements LocationDataSource {
  LocationDataSourceImpl();

  @override
  Future<LatLng> getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) throw LocationFailure(LocationIssue.serviceDisabled);
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw LocationFailure(LocationIssue.permissionDenied);
    }
    if (permission == LocationPermission.deniedForever) {
      throw LocationFailure(LocationIssue.permissionDeniedForever);
    }
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
    return LatLng(position.latitude, position.longitude);
  }

  @override
  Future<LatLng?> getLastKnownPosition() async {
    final position = await Geolocator.getLastKnownPosition();
    if (position == null) return null;
    return LatLng(position.latitude, position.longitude);
  }

  @override
  Future<bool> openSettings() => Geolocator.openLocationSettings();
}
