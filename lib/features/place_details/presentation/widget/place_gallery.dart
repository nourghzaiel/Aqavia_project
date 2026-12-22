import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/widget/app_back_button.dart';
import 'package:hawalayk/core/widget/app_network_image.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// معرض الصور (PageView + نقاط) + زر الرجوع + أزرار إضافية ([actions]) بالزاوية المقابلة.
class PlaceGallery extends StatefulWidget {
  const PlaceGallery({
    super.key,
    required this.images,
    this.actions = const [],
    this.height = 300,
  });

  final List<String> images;

  /// أزرار عائمة فوق الصورة (قلب المفضلة، مشاركة...)
  final List<Widget> actions;
  final double height;

  @override
  State<PlaceGallery> createState() => _PlaceGalleryState();
}

class _PlaceGalleryState extends State<PlaceGallery> {
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final images = widget.images;
    final top = MediaQuery.of(context).padding.top + 8;

    return SizedBox(
      height: widget.height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (images.isEmpty)
            const ColoredBox(
              color: AppColors.surface,
              child: Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: AppColors.textSecondary,
                  size: 48,
                ),
              ),
            )
          else
            PageView.builder(
              itemCount: images.length,
              onPageChanged: (i) => setState(() => _current = i),
              itemBuilder: (_, i) => AppNetworkImage(url: images[i]),
            ),
          PositionedDirectional(
            top: top,
            start: 16,
            child: const AppBackButton(),
          ),
          if (widget.actions.isNotEmpty)
            PositionedDirectional(
              top: top,
              end: 16,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < widget.actions.length; i++) ...[
                    if (i > 0) const SizedBox(width: 10),
                    widget.actions[i],
                  ],
                ],
              ),
            ),
          if (images.length > 1)
            Positioned(
              bottom: 36,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < images.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _current ? 18 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: i == _current
                            ? AppColors.white
                            : AppColors.white.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
