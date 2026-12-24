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

class PaymentsHistoryView extends StatelessWidget {
  const PaymentsHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.select((ProfileCubit c) => c.state.bookings);
    return HistoryScaffold(
      title: 'سجل الدفع',
      buttonLabel: 'العودة إلى حجوزاتي',
      onButton: () => context.pushReplacement(AppRoutes.activeBookings),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'عمليات الدفع والعرابين',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17),
            ),
          ),
          if (items.isEmpty) const Center(child: Text('ما من مدفوعات بعد')),
          for (final b in items)
            HistoryCard(
              children: [
                Row(
                  children: [
                    const Icon(Icons.restaurant_rounded, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text(b.placeName, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800))),
                    Text(
                      formatPrice(b.depositAmount),
                      style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                    ),
                  ],
                ),
                const Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: StatusChip('✓ تم الدفع', AppColors.success),
                ),
                HistoryRow(
                  Icons.account_balance_wallet_outlined,
                  'المحفظة: شام كاش'
                  '${b.transactionId.isEmpty ? '' : ' • رقم العملية: ${b.transactionId}'}',
                ),
                HistoryRow(
                  Icons.event_outlined,
                  'التاريخ: ${formatDate(b.date)} • ${formatTime12(b.time)}',
                ),
                HistoryRow(Icons.group_outlined, 'العدد: ${b.guests} أشخاص'),
              ],
            ),
        ],
      ),
    );
  }
}
