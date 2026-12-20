import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../style/app_colors.dart';

/// صورة من الإنترنت مع placeholder وخطأ جاهزين + زوايا دائرية اختيارية
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
    this.fit = BoxFit.cover,
  });

  final String url;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: fit,
        placeholder: (_, __) => Container(
          width: width,
          height: height,
          color: AppColors.surface,
        ),
        errorWidget: (_, __, ___) => Container(
          width: width,
          height: height,
          color: AppColors.surface,
          child: const Icon(Icons.image_not_supported_outlined,
              color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
