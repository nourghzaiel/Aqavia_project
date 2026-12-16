import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../style/app_icons.dart';
import 'circle_icon_button.dart';

/// سهم الرجوع الدائري (فوق صور التفاصيل والمنيو والحجز)
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CircleIconButton(
      icon: AppIcons.back,
      size: 44,
      onTap: onTap ?? () => context.pop(),
    );
  }
}
