import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// نتيجة المسار.
/// TODO:
/// - points كقائمة LatLng، distanceMeters، durationSeconds
/// - fromOsrmJson(Map) لتحويل رد OSRM (geometry.coordinates هي [lng, lat])
class RouteInfo extends Equatable {
  const RouteInfo({
    required this.points,
    required this.distanceMeters,
    required this.durationSeconds,
  });

  final List<LatLng> points;
  final double distanceMeters;
  final double durationSeconds;

  double get distanceKm => distanceMeters / 1000;

  String get formattedDuration {
    final totalMinutes = (durationSeconds / 60).round();
    if (totalMinutes < 60) return '$totalMinutes دقيقة';
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    return minutes == 0 ? '$hours ساعة' : '$hours ساعة و $minutes دقيقة';
  }

  factory RouteInfo.fromOsrmJson(Map<String, dynamic> json) {
    final routes = json['routes'] as List<dynamic>? ?? const [];
    if (routes.isEmpty) throw const FormatException('No route returned');
    final route = routes.first as Map<String, dynamic>;
    final geometry = route['geometry'] as Map<String, dynamic>? ?? const {};
    final coordinates = geometry['coordinates'] as List<dynamic>? ?? const [];
    final points = coordinates.map((coordinate) {
      final values = coordinate as List<dynamic>;
      return LatLng(
        (values[1] as num).toDouble(),
        (values[0] as num).toDouble(),
      );
    }).toList();
    return RouteInfo(
      points: points,
      distanceMeters: (route['distance'] as num).toDouble(),
      durationSeconds: (route['duration'] as num).toDouble(),
    );
  }

  @override
  List<Object?> get props => [points, distanceMeters, durationSeconds];
}
