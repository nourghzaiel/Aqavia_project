import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/map/presentation/place_map_extension.dart';
import 'map_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// - المكان المحدد (Marker المضغوط)
/// - أوامر الكاميرا (زر العودة لموقعي، التركيز على مكان)
/// - حالة تحميل الخريطة والـ tiles
/// الشاشة بتاخد [MapState.selectedPlace] وبتفتح صفحة التفاصيل بـ AppRoutes.placeDetails(id).
class MapCubit extends Cubit<MapState> {
  MapCubit() : super(const MapState(status: ViewStatus.loading));

  /// مستوى التكبير عند العودة لموقع المستخدم
  static const double userZoom = 16;

  /// عدد أخطاء الـ tiles المتتالية قبل ما نعتبر إنو التحميل فشل
  /// (خطأ أو اثنين ممكن يكونوا عابرين مع التحريك السريع)
  static const int _tileErrorThreshold = 3;

  int _commandId = 0;
  int _tileErrors = 0;

  /// الخريطة جهزت (انبنت وصار فيها كاميرا)
  void onMapReady() {
    emit(state.copyWith(status: ViewStatus.success));
  }

  /// فشل تحميل tile. بعد [_tileErrorThreshold] أخطاء منعرض بانر "تعذّر تحميل الخريطة"
  void onTileError() {
    _tileErrors++;
    if (_tileErrors >= _tileErrorThreshold && !state.tilesFailed) {
      emit(state.copyWith(tilesFailed: true));
    }
  }

  /// إعادة محاولة تحميل الـ tiles
  void reloadTiles() {
    _tileErrors = 0;
    emit(
      state.copyWith(
        tilesFailed: false,
        tilesReloadKey: state.tilesReloadKey + 1,
      ),
    );
  }

  /// ضغط على Marker: بنحدد المكان وبنحرك الكاميرا عليه
  void selectPlace(Place place) {
    emit(
      state.withSelected(
        place,
        cameraCommand: _command(place.position),
      ),
    );
  }

  /// ضغط على الخريطة الفاضية أو زر الإغلاق
  void clearSelection() {
    if (state.selectedPlace == null) return;
    emit(state.withSelected(null));
  }

  /// العودة لموقع المستخدم
  void recenterOn(LatLng location) {
    emit(state.copyWith(cameraCommand: _command(location, zoom: userZoom)));
  }

  CameraCommand _command(LatLng center, {double? zoom}) {
    return CameraCommand(id: ++_commandId, center: center, zoom: zoom);
  }
}
