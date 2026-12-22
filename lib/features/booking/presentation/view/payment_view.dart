import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/func/payment_validator.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/hero_sheet_scaffold.dart';
import 'package:hawalayk/core/widget/primary_button.dart';
import 'package:hawalayk/features/booking/data/model/booking_draft.dart';
import 'package:hawalayk/features/booking/presentation/manager/payment_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/payment_state.dart';
import 'package:hawalayk/features/booking/presentation/widget/payment_result_dialog.dart';
import 'package:hawalayk/features/booking/presentation/widget/payment_summary_card.dart';
import 'package:hawalayk/features/booking/presentation/widget/sham_cash_card.dart';
import 'package:hawalayk/features/booking/presentation/widget/transaction_id_formatter.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_cubit.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// دفع العربون عبر محفظة شام كاش: ملخص الحجز + إدخال رقم عملية الدفع + تأكيد.
/// بعد النجاح بيتحفظ الحجز وبينفتح التأكيد؛ ومع الفشل بيطلع حوار وبتقدر تعيد المحاولة.
class PaymentView extends StatefulWidget {
  const PaymentView({super.key, required this.draft});

  final BookingDraft draft;

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  final _formKey = GlobalKey<FormState>();
  final _transactionId = TextEditingController();

  @override
  void dispose() {
    _transactionId.dispose();
    super.dispose();
  }

  void _pay() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<PaymentCubit>().pay(widget.draft, transactionId: _transactionId.text);
  }

  void _onStateChanged(BuildContext context, PaymentState state) {
    if (state.status == ViewStatus.success && state.booking != null) {
      // الحجز انحفظ: حدّث إحصائيات البروفايل (التاب محفوظ بالذاكرة ما بيتحدّث لحالو)
      context.read<ProfileCubit>().load();
      _showSuccess(context, state.booking!.id);
    } else if (state.status == ViewStatus.failure) {
      _showFailure(context, state.errorMessage);
    }
  }

  void _showSuccess(BuildContext context, String bookingId) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: PaymentResultDialog(
          success: true,
          title: 'تم الدفع بنجاح',
          message: 'تم دفع العربون وتأكيد حجزك. بانتظارك!',
          primaryLabel: 'عرض تأكيد الحجز',
          onPrimary: () {
            Navigator.of(dialogContext).pop();
            context.go(AppRoutes.bookingConfirmation(bookingId));
          },
        ),
      ),
    );
  }

  void _showFailure(BuildContext context, String? message) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: PaymentResultDialog(
          success: false,
          title: 'فشل الدفع',
          message: message ?? 'تعذّرت عملية الدفع. جرّب مرة ثانية.',
          primaryLabel: 'إعادة المحاولة',
          onPrimary: () => Navigator.of(dialogContext).pop(),
          secondaryLabel: 'رجوع',
          onSecondary: () {
            Navigator.of(dialogContext).pop();
            context.pop();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    final image = draft.place.images.isNotEmpty ? draft.place.images.first : '';

    return BlocConsumer<PaymentCubit, PaymentState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStateChanged,
      builder: (context, state) {
        final processing = state.isProcessing;

        return PopScope(
          // ما منسمح بالرجوع أثناء معالجة الدفع
          canPop: !processing,
          child: HeroSheetScaffold(
            title: 'دفع العربون',
            subtitle: draft.place.name,
            imageUrl: image,
            heroHeight: 210,
            onBack: () {
              if (!processing) context.pop();
            },
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.lg,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    PaymentSummaryCard(
                      placeName: draft.place.name,
                      imageUrl: image,
                      date: draft.date,
                      time: draft.time,
                      guests: draft.guests,
                      depositAmount: draft.depositAmount,
                    ),
                    AppSpacing.gapMd,
                    const ShamCashCard(),
                    AppSpacing.gapLg,
                    Text(
                      'رقم عملية الدفع',
                      style: AppTextStyles.title.copyWith(
                        color: AppColors.primary,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _transactionId,
                      enabled: !processing,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.ltr,
                      inputFormatters: const [TransactionIdFormatter()],
                      validator: validateTransactionId,
                      onFieldSubmitted: (_) => _pay(),
                      style: AppTextStyles.title.copyWith(
                        fontSize: 22,
                        letterSpacing: 4,
                      ),
                      decoration: InputDecoration(
                        hintText: '0000 0000',
                        hintStyle: AppTextStyles.title.copyWith(
                          fontSize: 22,
                          letterSpacing: 4,
                          color: AppColors.textSecondary.withValues(alpha: 0.45),
                        ),
                        filled: true,
                        fillColor: AppColors.white.withValues(alpha: 0.7),
                        contentPadding: const EdgeInsets.symmetric(vertical: 18),
                        prefixIcon: const Padding(
                          padding: EdgeInsetsDirectional.only(start: 16, end: 8),
                          child: Icon(
                            Icons.account_balance_wallet_outlined,
                            color: AppColors.textSecondary,
                            size: 28,
                          ),
                        ),
                        prefixIconConstraints: const BoxConstraints(minWidth: 56),
                        border: OutlineInputBorder(
                          borderRadius: AppRadius.pillAll,
                          borderSide: const BorderSide(color: AppColors.divider),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: AppRadius.pillAll,
                          borderSide: const BorderSide(color: AppColors.divider),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: AppRadius.pillAll,
                          borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: AppRadius.pillAll,
                          borderSide: const BorderSide(color: AppColors.error),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: AppRadius.pillAll,
                          borderSide: const BorderSide(color: AppColors.error, width: 1.6),
                        ),
                      ),
                    ),
                    AppSpacing.gapLg,
                    PrimaryButton(
                      label: 'تأكيد الدفع',
                      icon: Icons.lock_outline_rounded,
                      isLoading: processing,
                      onPressed: _pay,
                    ),
                    AppSpacing.gapMd,
                    Row(
                      children: [
                        const Expanded(child: Divider(color: AppColors.divider)),
                        const SizedBox(width: 10),
                        const Icon(Icons.verified_user_outlined,
                            size: 20, color: AppColors.textSecondary),
                        const SizedBox(width: 6),
                        Text('لا يتم تحويل أي أموال حقيقية', style: AppTextStyles.caption),
                        const SizedBox(width: 10),
                        const Expanded(child: Divider(color: AppColors.divider)),
                      ],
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
