import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/func/price_helper.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/error_view.dart';
import 'package:hawalayk/core/widget/loading_view.dart';
import 'package:hawalayk/core/widget/primary_button.dart';
import 'package:hawalayk/core/widget/hero_sheet_scaffold.dart';
import 'package:hawalayk/features/booking/data/model/booking_slots.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_state.dart';
import 'package:hawalayk/features/booking/presentation/widget/booking_mini_summary.dart';
import 'package:hawalayk/features/booking/presentation/widget/deposit_note.dart';
import 'package:hawalayk/features/booking/presentation/widget/date_picker_section.dart';
import 'package:hawalayk/features/booking/presentation/widget/guests_counter.dart';
import 'package:hawalayk/features/booking/presentation/widget/time_slots_grid.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حجز طاولة: التاريخ، الوقت، عدد الأشخاص، ملخص الحجز، ثم الانتقال لدفع العربون.
class BookingView extends StatefulWidget {
  const BookingView({super.key, required this.placeId});

  final String placeId;

  @override
  State<BookingView> createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  @override
  void initState() {
    super.initState();
    context.read<BookingCubit>().loadPlace(widget.placeId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final place = state.place;
        return HeroSheetScaffold(
          title: 'احجز طاولتك',
          subtitle: place?.name,
          imageUrl: place != null && place.images.isNotEmpty
              ? place.images.first
              : null,
          child: _content(context, state),
        );
      },
    );
  }

  Widget _content(BuildContext context, BookingState state) {
    switch (state.status) {
      case ViewStatus.initial:
      case ViewStatus.loading:
        return const LoadingView();
      case ViewStatus.failure:
        return ErrorView(
          message: state.errorMessage ?? 'تعذّر تحميل المكان',
          onRetry: () => context.read<BookingCubit>().loadPlace(widget.placeId),
        );
      case ViewStatus.success:
        return _BookingBody(state: state, placeId: widget.placeId);
    }
  }
}

class _BookingBody extends StatelessWidget {
  const _BookingBody({required this.state, required this.placeId});

  final BookingState state;
  final String placeId;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookingCubit>();
    final place = state.place!;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DatePickerSection(
                  days: state.days,
                  selected: state.date,
                  onSelected: cubit.selectDate,
                ),
                AppSpacing.gapLg,
                TimeSlotsGrid(
                  slots: BookingSlots.all,
                  availableSlots: state.availableSlots,
                  selected: state.time,
                  onSelected: cubit.selectTime,
                ),
                AppSpacing.gapLg,
                GuestsCounter(
                  value: state.guests,
                  canIncrement: state.canIncrementGuests,
                  canDecrement: state.canDecrementGuests,
                  onIncrement: cubit.incrementGuests,
                  onDecrement: cubit.decrementGuests,
                ),
                AppSpacing.gapLg,
                BookingMiniSummary(
                  placeName: place.name,
                  imageUrl: place.images.isNotEmpty ? place.images.first : '',
                  date: state.date,
                  time: state.time,
                  guests: state.guests,
                  depositAmount: state.deposit,
                ),
                AppSpacing.gapMd,
                DepositNote(amount: state.deposit),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.md,
            ),
            child: PrimaryButton(
              label: state.time == null
                  ? 'اختر الوقت للمتابعة'
                  : 'متابعة لدفع العربون • ${formatPrice(state.deposit)}',
              icon: state.canContinue ? Icons.lock_outline_rounded : null,
              onPressed: state.canContinue
                  ? () => context.push(
                      AppRoutes.placePayment(placeId),
                      extra: state.draft,
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
