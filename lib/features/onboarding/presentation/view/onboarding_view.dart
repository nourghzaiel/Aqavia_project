import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/widget/primary_button.dart';
import 'package:hawalayk/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:hawalayk/features/onboarding/presentation/manager/onboarding_state.dart';
import 'package:hawalayk/features/onboarding/presentation/widget/onboarding_dots.dart';
import 'package:hawalayk/features/onboarding/presentation/widget/onboarding_page.dart';

/// الواجهات التعريفية (تظهر أول مرة بس): PageView + نقاط + التالي/تخطي/ابدأ الآن.
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    _controller.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finish() async {
    await context.read<OnboardingCubit>().complete();
    if (!mounted) return;
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          return Stack(
            children: [
              PageView.builder(
                controller: _controller,
                itemCount: state.pages.length,
                onPageChanged: context.read<OnboardingCubit>().onPageChanged,
                itemBuilder: (_, i) => OnboardingPage(data: state.pages[i]),
              ),
              if (!state.isLast)
                PositionedDirectional(
                  top: MediaQuery.of(context).padding.top + 10,
                  end: 16,
                  child: TextButton(
                    onPressed: _finish,
                    child: Text(
                      'تخطي',
                      style: AppTextStyles.title.copyWith(color: AppColors.primary),
                    ),
                  ),
                ),
              Positioned(
                left: 24,
                right: 24,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: _BottomBar(
                      state: state,
                      onNext: _next,
                      onStart: _finish,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.state, required this.onNext, required this.onStart});

  final OnboardingState state;
  final VoidCallback onNext;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    if (state.isLast) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // زر زجاجي بحدود ذهبية فوق الصورة
          GestureDetector(
            onTap: onStart,
            child: Container(
              height: 56,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.85),
                borderRadius: AppRadius.pillAll,
                border: Border.all(color: AppColors.goldLight, width: 1.4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ابدأ الآن', style: AppTextStyles.button),
                  const SizedBox(width: 8),
                  const Icon(AppIcons.next, size: 16, color: AppColors.white),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          OnboardingDots(count: state.pages.length, index: state.currentIndex, onDark: true),
        ],
      );
    }

    return Row(
      children: [
        OnboardingDots(count: state.pages.length, index: state.currentIndex),
        const Spacer(),
        SizedBox(
          width: 150,
          child: PrimaryButton(label: 'التالي', showArrow: true, onPressed: onNext),
        ),
      ],
    );
  }
}
