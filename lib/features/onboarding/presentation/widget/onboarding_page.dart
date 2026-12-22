import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/asset_backdrop.dart';
import 'package:hawalayk/core/widget/logo_mark.dart';
import 'package:hawalayk/features/onboarding/data/model/onboarding_page_data.dart';
import 'package:hawalayk/features/onboarding/presentation/widget/onboarding_art.dart';

/// صفحة تعريفية وحدة: خلفية (صورة) + طبقة لونية + عنوان + رسمة.
/// الصفحة الأخيرة (art = start) بتنعرض على خلفية داكنة مع اللوغو.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.data});

  final OnboardingPageData data;

  bool get _isStart => data.art == OnboardingArt.start;

  /// طبقة لونية فوق الخلفية: بتخلّي النص مقروء وبتحافظ على شكل الصورة
  LinearGradient _veil() {
    Color cream(double a) => AppColors.background.withValues(alpha: a);
    switch (data.art) {
      case OnboardingArt.start:
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryDark.withValues(alpha: 0.45),
            AppColors.primaryDark.withValues(alpha: 0.25),
            Colors.black.withValues(alpha: 0.6),
          ],
        );
      case OnboardingArt.map:
      case OnboardingArt.route:
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 0.22, 0.4, 0.8, 1],
          colors: [cream(0.95), cream(0.8), cream(0.05), cream(0.05), cream(0.9)],
        );
      case OnboardingArt.placeCard:
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [cream(0.88), cream(0.7), cream(0.88)],
        );
      case OnboardingArt.features:
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [cream(0.0), cream(0.0)],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (data.art == OnboardingArt.placeCard)
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: AssetBackdrop(asset: data.background),
          )
        else
          AssetBackdrop(asset: data.background),
        DecoratedBox(decoration: BoxDecoration(gradient: _veil())),
        SafeArea(child: _isStart ? _buildStart() : _buildContent()),
      ],
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 64, 24, 120),
      child: Column(
        children: [
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.h1.copyWith(
              fontSize: 27,
              height: 1.35,
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.body.copyWith(color: AppColors.textSecondary, height: 1.5),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(width: 320, height: 360, child: OnboardingArtView(art: data.art)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStart() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
      child: Column(
        children: [
          const Spacer(flex: 2),
          const LogoMark(height: 150),
          const SizedBox(height: 4),
          Text(
            'Hawalayk',
            style: AppTextStyles.h1.copyWith(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            data.subtitle,
            style: AppTextStyles.title.copyWith(color: AppColors.goldLight),
          ),
          const Spacer(),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.h1.copyWith(
              fontSize: 30,
              height: 1.4,
              color: AppColors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
