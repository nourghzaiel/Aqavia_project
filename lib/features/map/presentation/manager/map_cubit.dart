import 'package:flutter_bloc/flutter_bloc.dart';
import 'map_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - المكان المحدد (Marker المضغوط)
/// - التحكم بالكاميرا (زر العودة لموقعي)
/// - إرسال المكان المحدد لصفحة التفاصيل
class MapCubit extends Cubit<MapState> {
  MapCubit() : super(const MapState());

}
