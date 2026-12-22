import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_assets.dart';
import 'package:hawalayk/features/onboarding/data/model/onboarding_page_data.dart';
import 'package:hawalayk/features/onboarding/presentation/widget/onboarding_map_painter.dart';

/// رسمات الواجهات التعريفية (مبنية بالـ widgets، حجمها 320×360).
class OnboardingArtView extends StatelessWidget {
  const OnboardingArtView({super.key, required this.art});

  final OnboardingArt art;

  @override
  Widget build(BuildContext context) {
    switch (art) {
      case OnboardingArt.map:
        return const _MapArt();
      case OnboardingArt.placeCard:
        return const _PlaceCardArt();
      case OnboardingArt.route:
        return const _RouteArt();
      case OnboardingArt.features:
        return const _FeaturesArt();
      case OnboardingArt.start:
        return const SizedBox.shrink();
    }
  }
}

// ---------------------------------------------------------------- helpers

class _Bubble extends StatelessWidget {
  const _Bubble({required this.icon, required this.color, this.size = 40});

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2.5),
        boxShadow: AppShadows.soft,
      ),
      child: Icon(icon, color: AppColors.white, size: size * 0.52),
    );
  }
}

class _PlaceThumb extends StatelessWidget {
  const _PlaceThumb({this.size = 52});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        borderRadius: AppRadius.smAll,
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [AppColors.gold, AppColors.primaryLight],
        ),
      ),
      child: Icon(AppIcons.cafe, color: AppColors.white, size: size * 0.5),
    );
  }
}

class _Rating extends StatelessWidget {
  const _Rating({required this.value, this.suffix = ''});

  final String value;
  final String suffix;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(AppIcons.star, color: AppColors.star, size: 18),
        const SizedBox(width: 3),
        Text('$value$suffix', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

// -------------------------------------------------------------------- map

class _MapArt extends StatelessWidget {
  const _MapArt();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // موقع المستخدم
        Positioned(
          left: 118,
          top: 190,
          child: Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.14),
            ),
            alignment: Alignment.center,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 3),
              ),
            ),
          ),
        ),
        const Positioned(left: 36, top: 130, child: _Bubble(icon: AppIcons.cafe, color: AppColors.primary)),
        const Positioned(left: 236, top: 142, child: _Bubble(icon: AppIcons.restaurant, color: AppColors.gold)),
        const Positioned(left: 68, top: 262, child: _Bubble(icon: AppIcons.restaurant, color: AppColors.gold)),
        const Positioned(left: 226, top: 266, child: _Bubble(icon: AppIcons.cafe, color: AppColors.primary, size: 46)),
        // كرت معاينة عائم
        Positioned(
          left: 40,
          right: 40,
          top: 0,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: AppDecorations.floating(color: AppColors.white).copyWith(
              borderRadius: AppRadius.mdAll,
            ),
            child: Row(
              children: [
                const _PlaceThumb(),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('كافيه لونا', style: AppTextStyles.title),
                      const _Rating(value: '4.8'),
                    ],
                  ),
                ),
                const Icon(AppIcons.next, size: 16, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------- place card

class _PlaceCardArt extends StatelessWidget {
  const _PlaceCardArt();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.lgAll,
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: AppRadius.mdAll,
                child: SizedBox(
                  height: 120,
                  width: double.infinity,
                  child: Image.asset(
                    AppAssets.onboarding2,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [AppColors.goldLight, AppColors.gold, AppColors.primaryLight],
                        ),
                      ),
                      child: Icon(AppIcons.cafe, size: 64, color: AppColors.white),
                    ),
                  ),
                ),
              ),
              const PositionedDirectional(
                top: 10,
                end: 10,
                child: _Bubble(icon: AppIcons.favoriteBorder, color: AppColors.white, size: 34),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text('كافيه لونا', style: AppTextStyles.h2),
          const SizedBox(height: 4),
          const _Rating(value: '4.8', suffix: '  (2.4k تقييم)'),
          const SizedBox(height: 8),
          const Wrap(
            spacing: 6,
            children: [_MiniChip('كافيه'), _MiniChip('حلويات'), _MiniChip('مشروبات')],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(AppIcons.pin, size: 16, color: AppColors.primary),
              const SizedBox(width: 3),
              Text('0.8 كم', style: AppTextStyles.caption),
              const SizedBox(width: 14),
              const Icon(AppIcons.clock, size: 16, color: AppColors.primary),
              const SizedBox(width: 3),
              Text(
                'مفتوح الآن',
                style: AppTextStyles.caption.copyWith(color: AppColors.success, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const Spacer(),
          const Row(
            children: [
              Expanded(child: _ActionTile(icon: AppIcons.calendar, label: 'احجز طاولة')),
              SizedBox(width: 10),
              Expanded(child: _ActionTile(icon: AppIcons.menuBook, label: 'عرض المينيو')),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: const BoxDecoration(color: AppColors.surface, borderRadius: AppRadius.pillAll),
      child: Text(label, style: AppTextStyles.caption),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(color: AppColors.surface, borderRadius: AppRadius.smAll),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------ route

class _RouteArt extends StatelessWidget {
  const _RouteArt();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // الخريطة جاية من صورة الخلفية؛ هون بس المسار
        const Positioned(
          left: 0,
          right: 0,
          top: 0,
          bottom: 56,
          child: CustomPaint(painter: OnboardingMapPainter(route: true, drawBase: false)),
        ),
        // البداية (0.2, 0.8) والنهاية (0.78, 0.16) من الخريطة (320×304)
        const Positioned(left: 44, top: 222, child: _Bubble(icon: AppIcons.navigation, color: AppColors.primary, size: 40)),
        const Positioned(left: 230, top: 28, child: _Bubble(icon: AppIcons.cafe, color: AppColors.primary, size: 46)),
        Positioned(
          left: 24,
          top: 100,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: AppDecorations.floating(color: AppColors.white).copyWith(borderRadius: AppRadius.smAll),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.directions_car_rounded, size: 22, color: AppColors.textPrimary),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('3 د', style: AppTextStyles.title),
                    Text('800 م', style: AppTextStyles.caption),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 10,
          right: 10,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.mdAll,
              boxShadow: AppShadows.soft,
            ),
            child: Row(
              children: [
                const _PlaceThumb(size: 44),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('كافيه لونا', style: AppTextStyles.title),
                      Text('0.8 كم • 3 د', style: AppTextStyles.caption),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: const BoxDecoration(color: AppColors.primary, borderRadius: AppRadius.pillAll),
                  child: Text('ابدأ المسار', style: AppTextStyles.caption.copyWith(color: AppColors.white, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// --------------------------------------------------------------- features

class _FeaturesArt extends StatelessWidget {
  const _FeaturesArt();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.92,
      children: const [
        _FeatureTile(icon: AppIcons.pin, title: 'خريطة تفاعلية', subtitle: 'للمطاعم والكافيهات'),
        _FeatureTile(icon: AppIcons.calendar, title: 'حجز طاولة', subtitle: 'مع دفع عربون بسيط'),
        _FeatureTile(icon: AppIcons.star, title: 'تقييمات حقيقية', subtitle: 'من المستخدمين'),
        _FeatureTile(icon: AppIcons.menuBook, title: 'عرض المينيو', subtitle: 'والأسعار'),
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.9),
        borderRadius: AppRadius.mdAll,
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(color: AppColors.surface, shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.primary, size: 28),
          ),
          const SizedBox(height: 10),
          Text(title, style: AppTextStyles.title, textAlign: TextAlign.center),
          const SizedBox(height: 2),
          Text(subtitle, style: AppTextStyles.caption, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
