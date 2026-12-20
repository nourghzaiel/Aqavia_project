import 'package:latlong2/latlong.dart';

/// المسافة بالكيلومتر بين نقطتين
double distanceInKm(LatLng from, LatLng to) {
  return const Distance().as(LengthUnit.Meter, from, to) / 1000;
}

/// تنسيق المسافة للعرض: "800 م" أو "1.2 كم"
String formatDistance(double km) {
  if (km < 1) return '${(km * 1000).round()} م';
  return '${km.toStringAsFixed(1)} كم';
}
