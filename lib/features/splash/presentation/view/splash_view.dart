import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:hawalayk/core/util/app_assets.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/core/widget/corner_waves.dart';

/// شاشة البداية. حالياً بتروح على Login.
/// TODO(العضو 5): إذا المستخدم مسجّل دخول (AuthCubit) روح على AppRoutes.map بدل login.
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
      if (mounted) context.go(AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CornerWaves(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: Image.asset(AppAssets.logo),
          ),
        ),
      ),
    );
  }
}
