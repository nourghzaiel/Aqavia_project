import 'package:flutter_bloc/flutter_bloc.dart';
import 'map_state.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/model/place.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - المكان المحدد (Marker المضغوط)
/// - التحكم بالكاميرا (زر العودة لموقعي)
/// - إرسال المكان المحدد لصفحة التفاصيل
class MapCubit extends Cubit<MapState> {
  MapCubit() : super(const MapState());

  void onMapReady() => emit(state.copyWith(isReady: true));
  void selectPlace(Place place) => emit(state.copyWith(selectedPlace: place));
  void clearSelection() => emit(
    MapState(
      status: state.status,
      isReady: state.isReady,
      tilesFailed: state.tilesFailed,
      tilesReloadKey: state.tilesReloadKey,
    ),
  );
  void recenterOn(LatLng location) =>
      emit(state.copyWith(cameraCommand: CameraCommand(location)));
  void onTileError() => emit(state.copyWith(tilesFailed: true));
  void reloadTiles() => emit(
    state.copyWith(
      tilesFailed: false,
      tilesReloadKey: state.tilesReloadKey + 1,
    ),
  );
}
