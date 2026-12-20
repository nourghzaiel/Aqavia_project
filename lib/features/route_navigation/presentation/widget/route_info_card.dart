import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/circle_icon_button.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_state.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// كرت معلومات الرحلة: اسم الوجهة + المسافة + الزمن + زر إلغاء المسار.
/// بيظهر لحاله لما يكون في مسار جاهز، وغير هيك بيختفي.
class RouteInfoCard extends StatelessWidget {
  const RouteInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RouteCubit, RouteState>(
      buildWhen: (previous, current) =>
          previous.route != current.route ||
          previous.destinationName != current.destinationName,
      builder: (context, state) {
        final route = state.route;
        if (route == null) return const SizedBox.shrink();

        return Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: AppRadius.mdAll,
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  AppIcons.navigation,
                  color: AppColors.white,
                  size: 22,
                ),
              ),
              AppSpacing.gapMd,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.destinationName ?? 'الوجهة',
                      style: AppTextStyles.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    AppSpacing.gapXs,
                    Row(
                      children: [
                        _Stat(icon: AppIcons.pin, text: route.distanceText),
                        AppSpacing.gapMd,
                        _Stat(icon: AppIcons.clock, text: route.durationText),
                      ],
                    ),
                  ],
                ),
              ),
              AppSpacing.gapSm,
              CircleIconButton(
                icon: AppIcons.close,
                size: 40,
                backgroundColor: AppColors.surface,
                onTap: () => context.read<RouteCubit>().cancelRoute(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(text, style: AppTextStyles.body.copyWith(fontSize: 13)),
      ],
    );
  }
}
