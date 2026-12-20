import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/info_chip.dart';
import 'package:hawalayk/core/widget/primary_button.dart';
import 'package:hawalayk/core/widget/secondary_button.dart';
import 'package:hawalayk/features/filters/data/model/place_filter.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_cubit.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - Bottom sheet فيه كل الفلاتر + زر تطبيق + مسح
class FiltersSheet extends StatefulWidget {
  const FiltersSheet({super.key});

  /// يفتح الـ Sheet (يستدعيها FilterButton)
  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const FiltersSheet(),
  );

  @override
  State<FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends State<FiltersSheet> {
  /// خيارات التقييم: (القيمة، النص المعروض)
  static const _ratingOptions = [
    (0.0, 'الكل'),
    (3.0, '3+'),
    (4.0, '4+'),
    (4.5, '4.5+'),
  ];

  /// خيارات المسافة من موقع المستخدم: (أقصى مسافة بالكم، النص). null = الكل
  static const _distanceOptions = <(double?, String)>[
    (null, 'الكل'),
    (1.0, 'أقل من 1 كم'),
    (2.0, 'أقل من 2 كم'),
    (3.0, 'أقل من 3 كم'),
  ];

  /// مسودة الاختيار: لا تؤثر على الخريطة إلا عند الضغط على "تطبيق"
  late PlaceFilter _draft;

  @override
  void initState() {
    super.initState();
    _draft = context.read<FiltersCubit>().state.filter;
  }

  void _set(PlaceFilter filter) => setState(() => _draft = filter);

  /// زر "تطبيق": يحفظ المسودة في الـ Cubit ثم يغلق الـ Sheet
  void _onApplyPressed() {
    context.read<FiltersCubit>().updateFilter(_draft);
    context.pop();
  }

  /// زر "مسح": يرجّع كل الفلاتر للافتراضي ثم يغلق الـ Sheet
  void _onClearPressed() {
    context.read<FiltersCubit>().clearFilters();
    context.pop();
  }

  /// عنوان قسم (نوع المكان، التقييم...)
  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.sm),
    child: Text(title, style: AppTextStyles.title),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Center(
              child: Text('اختر ما يناسبك', style: AppTextStyles.h2),
            ),

            _section('نوع المكان'),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                InfoChip(
                  label: 'الكل',
                  selected: _draft.type == null,
                  onTap: () => _set(_draft.copyWith(clearType: true)),
                ),
                InfoChip(
                  label: 'مطاعم',
                  icon: AppIcons.restaurant,
                  selected: _draft.type == PlaceType.restaurant,
                  onTap: () =>
                      _set(_draft.copyWith(type: PlaceType.restaurant)),
                ),
                InfoChip(
                  label: 'كافيهات',
                  icon: AppIcons.cafe,
                  selected: _draft.type == PlaceType.cafe,
                  onTap: () => _set(_draft.copyWith(type: PlaceType.cafe)),
                ),
              ],
            ),
            _section('التقييم'),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final (value, label) in _ratingOptions)
                  InfoChip(
                    label: label,
                    icon: value == 0 ? null : AppIcons.star,
                    selected: _draft.minRating == value,
                    onTap: () => _set(_draft.copyWith(minRating: value)),
                  ),
              ],
            ),

            _section('المسافة'),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final (value, label) in _distanceOptions)
                  InfoChip(
                    label: label,
                    icon: value == null ? null : AppIcons.pin,
                    selected: _draft.maxDistanceKm == value,
                    onTap: () => _set(
                      value == null
                          ? _draft.copyWith(clearMaxDistance: true)
                          : _draft.copyWith(maxDistanceKm: value),
                    ),
                  ),
              ],
            ),
            _section('خصائص المكان'),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                InfoChip(
                  label: 'مناسب للعائلات',
                  icon: AppIcons.family,
                  selected: _draft.familyFriendly,
                  onTap: () => _set(
                    _draft.copyWith(familyFriendly: !_draft.familyFriendly),
                  ),
                ),
                InfoChip(
                  label: 'خالٍ من الأراكيل',
                  icon: AppIcons.noHookah,
                  selected: _draft.noHookah,
                  onTap: () =>
                      _set(_draft.copyWith(noHookah: !_draft.noHookah)),
                ),
                InfoChip(
                  label: 'مناسب للدراسة',
                  icon: AppIcons.study,
                  selected: _draft.studyFriendly,
                  onTap: () => _set(
                    _draft.copyWith(studyFriendly: !_draft.studyFriendly),
                  ),
                ),
              ],
            ),

            AppSpacing.gapLg,
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    label: 'مسح',
                    onPressed: _onClearPressed,
                  ),
                ),
                AppSpacing.gapMd,
                Expanded(
                  flex: 2,
                  child: PrimaryButton(
                    label: 'تطبيق',
                    onPressed: _onApplyPressed,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
