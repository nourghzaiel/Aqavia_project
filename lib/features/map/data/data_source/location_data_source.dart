import 'dart:async';

import 'package:flutter/services.dart' show MissingPluginException;
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/features/map/data/model/location_failures.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// التعامل المباشر مع Geolocator فقط (باقي التطبيق ما بيعرف إنو Geolocator موجود).
/// بيرمي [LocationException] لما يتعذّر الحصول على الموقع.
abstract class LocationDataSource {
  /// بيتأكد من الـ GPS والصلاحية (وبيطلبها إذا لازم) وبيرجّع الموقع الحالي.
  Future<LatLng> getCurrentLocation();

  /// فتح إعدادات التطبيق (لما تكون الصلاحية مرفوضة نهائياً)
  Future<void> openAppSettings();

  /// فتح إعدادات الموقع بالجهاز (لما يكون الـ GPS مطفي)
  Future<void> openLocationSettings();
}

class LocationDataSourceImpl implements LocationDataSource {
  LocationDataSourceImpl();

  /// أقصى مدة ننتظرها لتحديد الموقع
  static const Duration _timeout = Duration(seconds: 15);

  @override
  Future<LatLng> getCurrentLocation() async {
    try {
      return await _resolveLocation();
    } on PermissionDefinitionsNotFoundException {
      throw const LocationException(LocationFailures.permissionsNotDeclared);
    } on MissingPluginException {
      throw const LocationException(LocationFailures.pluginMissing);
    }
  }

  Future<LatLng> _resolveLocation() async {
    // 1) خدمة الموقع شغّالة؟
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationException(LocationFailures.serviceDisabled);
    }

    // 2) الصلاحية: بنتحقق، وإذا ما انطلبت قبل بنطلبها (بتطلع نافذة النظام)
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(LocationFailures.permissionDeniedForever);
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.unableToDetermine) {
      throw const LocationException(LocationFailures.permissionDenied);
    }

    // 3) تحديد الموقع الحالي
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: _timeout,
        ),
      );
      return LatLng(position.latitude, position.longitude);
    } on TimeoutException {
      throw const LocationException(LocationFailures.unavailable);
    } on LocationServiceDisabledException {
      throw const LocationException(LocationFailures.serviceDisabled);
    } on PermissionDeniedException {
      throw const LocationException(LocationFailures.permissionDenied);
    }
  }

  @override
  Future<void> openAppSettings() async {
    await Geolocator.openAppSettings();
  }

  @override
  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }
}
