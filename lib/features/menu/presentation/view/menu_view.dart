import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/widget/error_view.dart';
import 'package:hawalayk/core/widget/hero_sheet_scaffold.dart';
import 'package:hawalayk/core/widget/loading_view.dart';
import 'package:hawalayk/features/menu/presentation/manager/menu_cubit.dart';
import 'package:hawalayk/features/menu/presentation/manager/menu_state.dart';
import 'package:hawalayk/features/menu/presentation/widget/menu_category_tabs.dart';
import 'package:hawalayk/features/menu/presentation/widget/menu_item_tile.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// عرض الأصناف والتصنيفات والأسعار. قراءة فقط (بدون طلب/تعديل).
class MenuView extends StatefulWidget {
  const MenuView({super.key, required this.placeId});

  final String placeId;

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  @override
  void initState() {
    super.initState();
    context.read<MenuCubit>().load(widget.placeId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuCubit, MenuState>(
      builder: (context, state) {
        return HeroSheetScaffold(
          title: state.placeName ?? 'المينيو',
          subtitle: state.placeName == null ? null : 'المينيو',
          imageUrl: state.placeImage,
          child: _content(context, state),
        );
      },
    );
  }

  Widget _content(BuildContext context, MenuState state) {
    switch (state.status) {
      case ViewStatus.initial:
      case ViewStatus.loading:
        return const LoadingView();
      case ViewStatus.failure:
        return ErrorView(
          message: state.errorMessage ?? 'تعذّر تحميل المينيو',
          onRetry: () => context.read<MenuCubit>().load(widget.placeId),
        );
      case ViewStatus.success:
        return _MenuBody(state: state);
    }
  }
}

class _MenuBody extends StatelessWidget {
  const _MenuBody({required this.state});

  final MenuState state;

  @override
  Widget build(BuildContext context) {
    if (state.items.isEmpty) {
      return Center(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Text(
            'ما في أصناف بالمينيو حالياً.',
            style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    final items = state.visibleItems;
    return Column(
      children: [
        AppSpacing.gapMd,
        MenuCategoryTabs(
          categories: state.categories,
          selected: state.selectedCategory,
          onSelected: context.read<MenuCubit>().selectCategory,
        ),
        AppSpacing.gapSm,
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => MenuItemTile(item: items[index]),
          ),
        ),
      ],
    );
  }
}
