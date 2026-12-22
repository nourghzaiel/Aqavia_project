import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_assets.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/core/widget/asset_backdrop.dart';
import 'package:hawalayk/core/widget/logo_mark.dart';
import 'package:hawalayk/features/splash/presentation/manager/splash_cubit.dart';
import 'package:hawalayk/features/splash/presentation/manager/splash_state.dart';
import 'package:hawalayk/features/splash/presentation/widget/splash_tagline.dart';

/// شاشة البداية: اللوغو + اسم التطبيق + العبارة، وبعد ثانيتين بتروح للوجهة
/// يلي بيحددها [SplashCubit] (خريطة / تعريف / تسجيل دخول).
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(AppConstants.splashDuration, () {
      if (!mounted) return;
      context.read<SplashCubit>().resolveNextRoute();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return BlocListener<SplashCubit, SplashState>(
      listenWhen: (previous, current) => current.nextRoute != null,
      listener: (context, state) => context.go(state.nextRoute!),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            // الخلفية الكاملة (موجات عنابية + ذهبي) من الصورة
            const Positioned.fill(
              child: AssetBackdrop(asset: AppAssets.splashBackground),
            ),
            // صورة المكان أسفل الشاشة بحافة منحنية
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: height * 0.34,
              child: ClipPath(
                clipper: _CurvedTopClipper(),
                child: const AssetBackdrop(
                  asset: AppAssets.splashInterior,
                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),
            SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(bottom: height * 0.26),
                  child: Center(
                    child: TweenAnimationBuilder<double>(
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOutCubic,
                      tween: Tween(begin: 0, end: 1),
                      builder: (context, t, child) => Opacity(
                        opacity: t,
                        child: Transform.scale(scale: 0.88 + 0.12 * t, child: child),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const LogoMark(height: 190),
                          const SizedBox(height: 6),
                          Text(
                            'Hawalayk',
                            style: AppTextStyles.h1.copyWith(
                              fontSize: 46,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const SplashTagline(text: 'اكتشف الأماكن التي تناسبك'),
                        ],
                      ),
                    ),
                  ),
                ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CurvedTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, 56)
      ..quadraticBezierTo(size.width * 0.28, 0, size.width * 0.58, 30)
      ..quadraticBezierTo(size.width * 0.86, 58, size.width, 14)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
