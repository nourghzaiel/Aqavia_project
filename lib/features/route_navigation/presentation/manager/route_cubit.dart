import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/route_navigation/data/Repository/route_repository.dart';
import 'route_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 3 — المسارات والتنقل
/// TODO:
/// - تحديد الوجهة وموقع البداية
/// - تغيير الوجهة / إلغاء المسار
/// - حالات: تحميل، فشل، لا يوجد مسار
class RouteCubit extends Cubit<RouteState> {
  RouteCubit(this._repository) : super(const RouteState());

  // ignore: unused_field
  final RouteRepository _repository;
}
