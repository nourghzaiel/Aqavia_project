import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/error_view.dart';
import 'package:hawalayk/core/widget/loading_view.dart';
import 'package:hawalayk/core/widget/primary_button.dart';
import 'package:hawalayk/core/widget/secondary_button.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_confirmation_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_confirmation_state.dart';
import 'package:hawalayk/features/booking/presentation/widget/booking_summary_card.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// رسالة تأكيد الحجز + تفاصيله (بعد نجاح دفع العربون).
class BookingConfirmationView extends StatefulWidget {
  const BookingConfirmationView({super.key, required this.bookingId});

  final String bookingId;

  @override
  State<BookingConfirmationView> createState() =>
      _BookingConfirmationViewState();
}

class _BookingConfirmationViewState extends State<BookingConfirmationView> {
  @override
  void initState() {
    super.initState();
    context.read<BookingConfirmationCubit>().load(widget.bookingId);
  }

  @override
  Widget build(BuildContext context) {
    // وصلنا هون بـ context.go (الستاك فيه هالشاشة بس): الرجوع بيودّي للخريطة بدل ما يسكّر التطبيق
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(AppRoutes.map);
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('تأكيد الحجز'),
        ),
        body: BlocBuilder<BookingConfirmationCubit, BookingConfirmationState>(
          builder: (context, state) {
            switch (state.status) {
              case ViewStatus.initial:
              case ViewStatus.loading:
                return const LoadingView();
              case ViewStatus.failure:
                return ErrorView(
                  message: state.errorMessage ?? 'تعذّر تحميل الحجز',
                  onRetry: () => context
                      .read<BookingConfirmationCubit>()
                      .load(widget.bookingId),
                );
              case ViewStatus.success:
                return _ConfirmationBody(booking: state.booking!);
            }
          },
        ),
      ),
    );
  }
}

class _ConfirmationBody extends StatelessWidget {
  const _ConfirmationBody({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.success.withValues(alpha: 0.12),
            ),
            child: const Icon(
              AppIcons.verified,
              color: AppColors.success,
              size: 52,
            ),
          ),
          AppSpacing.gapMd,
          const Text('تم تأكيد حجزك', style: AppTextStyles.h1),
          AppSpacing.gapSm,
          Text(
            'رقم الحجز: ${booking.reference}',
            style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
          ),
          AppSpacing.gapLg,
          BookingSummaryCard(
            title: 'تفاصيل الحجز',
            depositLabel: 'العربون المدفوع',
            placeName: booking.placeName,
            date: booking.date,
            time: booking.time,
            guests: booking.guests,
            depositAmount: booking.depositAmount,
          ),
          AppSpacing.gapLg,
          PrimaryButton(
            label: 'العودة للرئيسية',
            onPressed: () => context.go(AppRoutes.map),
          ),
          AppSpacing.gapSm,
          SecondaryButton(
            label: 'حجوزاتي',
            icon: AppIcons.calendar,
            onPressed: () => context.go(AppRoutes.activeBookings),
          ),
        ],
      ),
    );
  }
}
