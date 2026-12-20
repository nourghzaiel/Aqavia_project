import 'package:flutter/foundation.dart' show debugPrint;
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'package:hawalayk/features/map/data/data_source/location_data_source.dart';
import 'package:hawalayk/features/map/data/model/location_failures.dart';

class LocationRepositoryImpl implements LocationRepository {
  LocationRepositoryImpl(this._dataSource);

  final LocationDataSource _dataSource;

  @override
  Future<Result<LatLng>> getCurrentLocation() async {
    try {
      return Success(await _dataSource.getCurrentLocation());
    } on LocationException catch (e) {
      return Failed(e.failure);
    } catch (e, st) {
      // أي خطأ غير متوقع من الـ plugin (مثلاً منصة ما بتدعم الموقع)
      debugPrint('Location error: $e\n$st');
      return const Failed(LocationFailures.unavailable);
    }
  }

  @override
  Future<void> openAppSettings() async {
    try {
      await _dataSource.openAppSettings();
    } catch (_) {/* ما في شي نعملو إذا ما انفتحت الإعدادات */}
  }

  @override
  Future<void> openLocationSettings() async {
    try {
      await _dataSource.openLocationSettings();
    } catch (_) {/* نفس الشي */}
  }
}
