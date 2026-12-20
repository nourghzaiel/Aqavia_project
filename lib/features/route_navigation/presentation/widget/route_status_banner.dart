import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_failure.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_state.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// شريط حالة المسار: تحميل / خطأ / لا إنترنت / لا يوجد مسار / تعذّر تحديد الموقع.
/// بيختفي لما يكون المسار جاهز أو ما في وجهة مختارة.
class RouteStatusBanner extends StatelessWidget {
  const RouteStatusBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RouteCubit, RouteState>(
      buildWhen: (previous, current) =>
          previous.status != current.status ||
          previous.failure != current.failure,
      builder: (context, state) {
        if (state.status == ViewStatus.loading) {
          return const _BannerBox(
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.primary,
                ),
              ),
              AppSpacing.gapSm,
              Expanded(
                child: Text('جاري تحديد المسار...', style: AppTextStyles.body),
              ),
            ],
          );
        }

        final failure = state.failure;
        if (state.status == ViewStatus.failure && failure != null) {
          // ما في فايدة من إعادة المحاولة قبل ما ينحدد موقع المستخدم
          final canRetry = failure is! LocationFailure;
          final cubit = context.read<RouteCubit>();

          return _BannerBox(
            children: [
              Icon(_iconFor(failure), color: AppColors.primary, size: 22),
              AppSpacing.gapSm,
              Expanded(
                child: Text(failure.message, style: AppTextStyles.body),
              ),
              if (canRetry)
                TextButton(
                  onPressed: cubit.retry,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    textStyle: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: const Text('إعادة المحاولة'),
                ),
              IconButton(
                onPressed: cubit.cancelRoute,
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  AppIcons.close,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  IconData _iconFor(Failure failure) {
    if (failure is NoInternetFailure) return Icons.wifi_off_rounded;
    if (failure is LocationFailure) return Icons.location_off_rounded;
    if (failure is NoRouteFailure) return Icons.alt_route_rounded;
    return Icons.error_outline_rounded;
  }
}

class _BannerBox extends StatelessWidget {
  const _BannerBox({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: AppRadius.mdAll,
        boxShadow: AppShadows.soft,
      ),
      child: Row(children: children),
    );
  }
}
