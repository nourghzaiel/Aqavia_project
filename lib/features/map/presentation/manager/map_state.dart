import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class CameraCommand extends Equatable {
  const CameraCommand(this.center, {this.zoom});
  final LatLng center;
  final double? zoom;
  @override
  List<Object?> get props => [center, zoom];
}

class MapState extends Equatable {
  const MapState({
    this.status = ViewStatus.initial,
    this.selectedPlace,
    this.isReady = false,
    this.tilesFailed = false,
    this.tilesReloadKey = 0,
    this.cameraCommand,
  });

  final ViewStatus status;
  final Place? selectedPlace;
  final bool isReady;
  final bool tilesFailed;
  final int tilesReloadKey;
  final CameraCommand? cameraCommand;

  MapState copyWith({
    ViewStatus? status,
    Place? selectedPlace,
    bool? isReady,
    bool? tilesFailed,
    int? tilesReloadKey,
    CameraCommand? cameraCommand,
  }) => MapState(
    status: status ?? this.status,
    selectedPlace: selectedPlace,
    isReady: isReady ?? this.isReady,
    tilesFailed: tilesFailed ?? this.tilesFailed,
    tilesReloadKey: tilesReloadKey ?? this.tilesReloadKey,
    cameraCommand: cameraCommand,
  );

  @override
  List<Object?> get props => [
    status,
    selectedPlace,
    isReady,
    tilesFailed,
    tilesReloadKey,
    cameraCommand,
  ];
}
