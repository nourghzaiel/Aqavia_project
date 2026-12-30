import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// المسافة بالمتر بين نقطتين على سطح الأرض (معادلة Haversine).
double distanceBetween(LatLng a, LatLng b) {
  const earthRadius = 6371000.0;
  final dLat = _radians(b.latitude - a.latitude);
  final dLng = _radians(b.longitude - a.longitude);
  final sinLat = math.sin(dLat / 2);
  final sinLng = math.sin(dLng / 2);
  final h =
      sinLat * sinLat +
      math.cos(_radians(a.latitude)) *
          math.cos(_radians(b.latitude)) *
          sinLng *
          sinLng;
  return 2 * earthRadius * math.asin(math.min(1.0, math.sqrt(h)));
}

double _radians(double degrees) => degrees * math.pi / 180;

/// تقدّم المستخدم على المسار: وين صار، قديش ضل، وهل ابتعد عن الطريق.
class RouteProgress {
  const RouteProgress({
    required this.index,
    required this.offRouteMeters,
    required this.remaining,
  });

  /// رقم أقرب نقطة بالمسار الأصلي لموقع المستخدم
  final int index;

  /// بعد المستخدم عن أقرب نقطة بالمسار (بالمتر). إذا كبير = طلع عن الطريق
  final double offRouteMeters;

  /// الجزء الباقي من المسار: بيبدأ من موقع المستخدم نفسه، مع المسافة والزمن الباقيين
  final RouteInfo remaining;

  /// [base] المسار الأصلي من OSRM، [position] موقع المستخدم الحالي،
  /// [fromIndex] من وين نبدأ البحث (النقاط يلي قطعها المستخدم ما منرجع لها).
  static RouteProgress compute({
    required RouteInfo base,
    required LatLng position,
    int fromIndex = 0,
  }) {
    final points = base.points;
    if (points.isEmpty) {
      return RouteProgress(
        index: 0,
        offRouteMeters: double.infinity,
        remaining: base,
      );
    }
    var nearest = fromIndex.clamp(0, points.length - 1);
    var best = double.infinity;

    for (var i = nearest; i < points.length; i++) {
      final d = distanceBetween(position, points[i]);
      if (d < best) {
        best = d;
        nearest = i;
      }
    }

    final remainingPoints = <LatLng>[position, ...points.sublist(nearest + 1)];

    // نسبة الجزء الباقي من طول المسار كلو، منطبقها على مسافة وزمن OSRM
    final totalLength = _pathLength(points);
    final remainingLength = _pathLength(remainingPoints);
    final ratio = totalLength == 0
        ? 0.0
        : (remainingLength / totalLength).clamp(0.0, 1.0);

    return RouteProgress(
      index: nearest,
      offRouteMeters: best,
      remaining: RouteInfo(
        points: remainingPoints,
        distanceMeters: base.distanceMeters * ratio,
        durationSeconds: base.durationSeconds * ratio,
      ),
    );
  }

  static double _pathLength(List<LatLng> points) {
    var total = 0.0;
    for (var i = 1; i < points.length; i++) {
      total += distanceBetween(points[i - 1], points[i]);
    }
    return total;
  }
}
