import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/info_chip.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_state.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// كرت معلومات الرحلة أسفل الخريطة: اسم الوجهة + المسافة + الزمن التقريبي
/// + زر إلغاء المسار. بيظهر بس لما يكون في مسار جاهز.
class RouteInfoCard extends StatelessWidget {
  const RouteInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RouteCubit, RouteState>(
      builder: (context, state) {
        final route = state.route;
        final destination = state.destination;
        if (!state.hasRoute || route == null || destination == null) {
          return const SizedBox.shrink();
        }

        return Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: AppRadius.lgAll,
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(AppIcons.directions,
                      color: AppColors.primary, size: 24),
                  AppSpacing.gapSm,
                  Expanded(
                    child: Text(
                      state.arrived
                          ? 'وصلت إلى ${destination.name}'
                          : 'الطريق إلى ${destination.name}',
                      style: AppTextStyles.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              AppSpacing.gapSm,
              Row(
                children: [
                  Expanded(
                    child: state.arrived
                        ? const SizedBox.shrink()
                        : Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.xs,
                            children: [
                              InfoChip(
                                label: formatDistance(route.distanceKm),
                                icon: AppIcons.pin,
                              ),
                              // الزمن محسوب لسيارة (بروفايل driving بـ OSRM) فمنوضّح
                              InfoChip(
                                label: '${route.formattedDuration} بالسيارة',
                                icon: AppIcons.clock,
                              ),
                            ],
                          ),
                  ),
                  TextButton(
                    onPressed: context.read<RouteCubit>().cancelRoute,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      textStyle: AppTextStyles.body.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    child: Text(state.arrived ? 'إغلاق' : 'إلغاء المسار'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
