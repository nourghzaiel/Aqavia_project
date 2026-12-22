import 'package:flutter/material.dart';

import '../style/app_colors.dart';

/// صورة خلفية من الـ assets مع بديل لوني إذا الصورة مو موجودة.
/// (بيخلّي التطبيق يشتغل حتى قبل ما تنضاف صور الخلفيات)
class AssetBackdrop extends StatelessWidget {
  const AssetBackdrop({super.key, required this.asset, this.alignment = Alignment.center});

  final String asset;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: alignment,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [AppColors.goldLight, AppColors.surface, AppColors.surfaceDark],
          ),
        ),
      ),
    );
  }
}
