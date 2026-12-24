import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hawalayk/core/func/date_helper.dart';
import 'package:hawalayk/core/func/price_helper.dart';
import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_cubit.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_state.dart';
import 'package:hawalayk/features/profile/presentation/widget/history_scaffold.dart';

class ActiveBookingsView extends StatefulWidget {
  const ActiveBookingsView({super.key});

  @override
  State<ActiveBookingsView> createState() => _ActiveBookingsViewState();
}

class _ActiveBookingsViewState extends State<ActiveBookingsView> {
  bool _upcoming = true;

  Future<void> _cancel(Booking b) async {
    final cubit = context.read<ProfileCubit>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('إلغاء الحجز؟'),
        content: Text('رح يتلغى حجزك بـ ${b.placeName}.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('رجوع'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('إلغاء الحجز'),
          ),
        ],
      ),
    );
    if (ok == true) await cubit.cancelBooking(b.id);
  }

  Widget _tab(String label, bool value) {
    final selected = _upcoming == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _upcoming = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? AppColors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final items =
            state.bookings.where((b) => b.isActive == _upcoming).toList();
        return HistoryScaffold(
          title: 'حجوزاتي',
          buttonLabel: 'حجز طاولة جديدة',
          buttonIcon: Icons.edit_calendar_rounded,
          onButton: () => context.go(AppRoutes.map),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    _tab('الحجوزات القادمة', true),
                    _tab('الحجوزات السابقة', false),
                  ],
                ),
              ),
              if (items.isEmpty) const Center(child: Text('ما من حجوزات بعد')),
              for (final b in items) _card(b),
            ],
          ),
        );
      },
    );
  }

  Widget _card(Booking b) {
    final cancelled = b.status == BookingStatus.cancelled;
    return HistoryCard(
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.restaurant_rounded, color: AppColors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    b.placeName,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'رقم الحجز: ${b.reference}',
                    style: const TextStyle(color: AppColors.gold),
                  ),
                ],
              ),
            ),
            if (b.isActive)
              const StatusChip('✓ مؤكد', AppColors.success)
            else
              StatusChip(
                cancelled ? 'ملغي' : 'مكتمل',
                cancelled ? AppColors.error : AppColors.textSecondary,
              ),
          ],
        ),
        HistoryRow(
          Icons.calendar_month_outlined,
          '${formatDate(b.date)} • ${formatTime12(b.time)}',
        ),
        HistoryRow(Icons.group_outlined, 'عدد الأشخاص: ${b.guests}'),
        HistoryRow(
          Icons.credit_card_outlined,
          'العربون المدفوع: ${formatPrice(b.depositAmount)}',
        ),
        if (b.isActive) ...[
          const Divider(height: 24, color: AppColors.divider),
          Wrap(
            spacing: 8,
            children: [
              FilledButton.tonal(
                onPressed: () =>
                    context.push(AppRoutes.bookingConfirmation(b.id)),
                child: const Text('تفاصيل الحجز'),
              ),
              FilledButton.tonal(
                onPressed: () => _cancel(b),
                child: const Text('إلغاء الحجز'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
