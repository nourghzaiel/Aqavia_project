import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_state.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// طبقة رسم المسار. العضو 2 بيحطها داخل `FlutterMap(children: [...])`
/// بعد الـ TileLayer وقبل الـ Markers حتى تبقى الدبابيس فوق الخط.
class RoutePolylineLayer extends StatelessWidget {
  const RoutePolylineLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RouteCubit, RouteState>(
      buildWhen: (previous, current) => previous.route != current.route,
      builder: (context, state) {
        final route = state.route;
        if (route == null) return const SizedBox.shrink();

        return PolylineLayer(
          polylines: [
            Polyline(
              points: route.points,
              strokeWidth: 5,
              color: AppColors.primary,
              borderStrokeWidth: 2,
              borderColor: AppColors.white,
              strokeCap: StrokeCap.round,
              strokeJoin: StrokeJoin.round,
            ),
          ],
        );
      },
    );
  }
}
