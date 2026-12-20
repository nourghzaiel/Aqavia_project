import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// طبقة رسم المسار. بتنحط داخل children الخاصة بـ FlutterMap بنفس خريطة العضو 2
/// (بعد TileLayer وقبل الـ Markers). إذا ما في مسار بترجع widget فاضي.
class RoutePolylineLayer extends StatelessWidget {
  const RoutePolylineLayer({super.key});

  @override
  Widget build(BuildContext context) {
    // منسمع بس لتغيّر المسار (مو كل تغيّر بالـ state)
    final route = context.select((RouteCubit cubit) => cubit.state.route);

    if (route == null || route.points.length < 2) {
      return const SizedBox.shrink();
    }

    return PolylineLayer(
      polylines: [
        Polyline(
          points: route.points,
          strokeWidth: 6,
          color: AppColors.primary,
          // إطار أبيض حتى يبين الخط فوق الشوارع بالخريطة
          borderStrokeWidth: 2,
          borderColor: AppColors.white,
          strokeCap: StrokeCap.round,
          strokeJoin: StrokeJoin.round,
        ),
      ],
    );
  }
}
