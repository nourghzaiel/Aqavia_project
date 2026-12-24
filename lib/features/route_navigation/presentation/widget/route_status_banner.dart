import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/map/presentation/widget/map_status_banner.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_failure.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_state.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// بانر أعلى الخريطة: حالة التحميل / الخطأ / لا إنترنت / لا يوجد مسار.
/// بيستخدم نفس شكل [MapStatusBanner] تبع العضو 2 ليكون الشكل موحد.
/// بيرجع widget فاضي إذا ما في تحميل ولا خطأ.
class RouteStatusBanner extends StatelessWidget {
  const RouteStatusBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RouteCubit, RouteState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const MapStatusBanner(
            icon: Icons.alt_route_rounded,
            message: 'جاري رسم المسار...',
          );
        }

        if (!state.hasFailure) return const SizedBox.shrink();

        final failure = state.failure;
        return MapStatusBanner(
          icon: _iconFor(failure),
          message: failure?.message ?? 'تعذّر جلب المسار',
          actionLabel: 'إعادة المحاولة',
          onAction: () => _retry(context),
          // الإغلاق = إلغاء المسار كلو
          onClose: context.read<RouteCubit>().cancelRoute,
        );
      },
    );
  }

  IconData _iconFor(Failure? failure) {
    if (failure is NoInternetFailure) return Icons.wifi_off_rounded;
    if (failure is NoRouteFailure) return Icons.alt_route_rounded;
    if (failure is LocationFailure) return Icons.location_off_rounded;
    return Icons.error_outline_rounded;
  }

  void _retry(BuildContext context) {
    final location = context.read<LocationCubit>();
    final origin = location.state.userLocation;

    // الفشل كان بسبب الموقع ولسا ما تحدد: منحاول نحدده أول
    if (origin == null) {
      location.fetchLocation();
      return;
    }
    context.read<RouteCubit>().retry(origin: origin);
  }
}
