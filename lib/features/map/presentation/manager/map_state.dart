import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// أمر تحريك الكاميرا. الـ Cubit بيصدره والـ View بينفذه بأنيميشن.
/// [id] بيخلي كل أمر مختلف عن يلي قبله (حتى لو نفس الوجهة).
class CameraCommand extends Equatable {
  const CameraCommand({required this.id, required this.center, this.zoom});

  final int id;
  final LatLng center;

  /// null = حافظ على التكبير الحالي بشرط ما يكون أقل من مستوى مناسب لعرض مكان
  final double? zoom;

  @override
  List<Object?> get props => [id, center, zoom];
}

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// حالة الخريطة.
/// - [status]: loading لحد ما تجهز الخريطة، بعدها success
/// - [selectedPlace]: المكان المحدد (Marker المضغوط)
/// - [tilesFailed]: تعذّر تحميل الـ tiles (غالباً ما في إنترنت)
class MapState extends Equatable {
  const MapState({
    this.status = ViewStatus.initial,
    this.selectedPlace,
    this.cameraCommand,
    this.tilesFailed = false,
    this.tilesReloadKey = 0,
  });

  final ViewStatus status;
  final Place? selectedPlace;
  final CameraCommand? cameraCommand;
  final bool tilesFailed;

  /// بيتغير لما نعيد تحميل الـ tiles (بيتحط كـ key على TileLayer)
  final int tilesReloadKey;

  bool get isReady => status == ViewStatus.success;

  MapState copyWith({
    ViewStatus? status,
    CameraCommand? cameraCommand,
    bool? tilesFailed,
    int? tilesReloadKey,
  }) {
    return MapState(
      status: status ?? this.status,
      selectedPlace: selectedPlace,
      cameraCommand: cameraCommand ?? this.cameraCommand,
      tilesFailed: tilesFailed ?? this.tilesFailed,
      tilesReloadKey: tilesReloadKey ?? this.tilesReloadKey,
    );
  }

  /// نسخة بمكان محدد (أو null لإلغاء التحديد)
  MapState withSelected(Place? place, {CameraCommand? cameraCommand}) {
    return MapState(
      status: status,
      selectedPlace: place,
      cameraCommand: cameraCommand ?? this.cameraCommand,
      tilesFailed: tilesFailed,
      tilesReloadKey: tilesReloadKey,
    );
  }

  @override
  List<Object?> get props =>
      [status, selectedPlace, cameraCommand, tilesFailed, tilesReloadKey];
}
