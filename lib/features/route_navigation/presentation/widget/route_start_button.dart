import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_state.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// زر "ابدأ المسار" للمكان المحدد على الخريطة (شكل كبسولة صغيرة).
/// بياخد موقع المستخدم من LocationCubit (العضو 2) وبيطلب المسار من RouteCubit.
/// جديد: ما عدّلنا على MapPlacePreviewCard تبع العضو 2، الزر مستقل بملفو.
class RouteStartButton extends StatelessWidget {
  const RouteStartButton({super.key, required this.place});

  final Place place;

  void _start(BuildContext context) {
    context.read<RouteCubit>().showRouteTo(
          destination: place,
          origin: context.read<LocationCubit>().state.userLocation,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RouteCubit, RouteState>(
      buildWhen: (prev, curr) => prev.isLoading != curr.isLoading,
      builder: (context, state) {
        final loading = state.isLoading;

        return Container(
          decoration: BoxDecoration(
            borderRadius: AppRadius.pillAll,
            boxShadow: AppShadows.soft,
          ),
          child: Material(
            color: AppColors.primary,
            borderRadius: AppRadius.pillAll,
            child: InkWell(
              borderRadius: AppRadius.pillAll,
              onTap: loading ? null : () => _start(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 13,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (loading)
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    else
                      const Icon(AppIcons.directions,
                          size: 20, color: AppColors.white),
                    const SizedBox(width: 8),
                    Text(
                      'ابدأ المسار',
                      style: AppTextStyles.button.copyWith(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
