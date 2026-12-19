import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/features/search/presentation/manager/search_cubit.dart';
import 'package:hawalayk/features/search/presentation/manager/search_state.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - حقل البحث الكبسولة (انظروا التصميم)
class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // نبدأ بآخر نص محفوظ في الـ Cubit حتى لا يختلف الحقل عن الحالة
    _controller = TextEditingController(
      text: context.read<SearchCubit>().state.query,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onClearPressed() {
    _controller.clear();
    context.read<SearchCubit>().onQueryChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SearchCubit, SearchState>(
      listenWhen: (previous, current) =>
          current.query.isEmpty && previous.query.isNotEmpty,
      listener: (_, __) => _controller.clear(),
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        decoration: AppDecorations.floating(),
        child: Row(
          children: [
            const Icon(AppIcons.search, color: AppColors.primary),
            AppSpacing.gapSm,
            Expanded(
              child: TextField(
                controller: _controller,
                style: AppTextStyles.body,
                textInputAction: TextInputAction.search,
                onChanged: context.read<SearchCubit>().onQueryChanged,
                decoration: InputDecoration(
                  hintText: 'ابحث عن مطعم او كافيه',
                  hintStyle: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  filled: false,
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            GestureDetector(
              onTap: _onClearPressed,
              child: const Padding(
                padding: EdgeInsetsDirectional.only(start: AppSpacing.sm),
                child: Icon(
                  AppIcons.close,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
