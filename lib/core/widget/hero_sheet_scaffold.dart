
import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_shapes.dart';
import '../style/app_text_styles.dart';
import 'app_back_button.dart';
import 'app_network_image.dart';

/// هيكل الشاشات الفخمة: صورة بالأعلى وورقة محتوى بالأسفل.
class HeroSheetScaffold extends StatelessWidget {
  const HeroSheetScaffold({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.imageUrl,
    this.heroHeight = 240,
    this.trailing,
    this.onBack,
  });

  final String title;
  final String? subtitle;
  final String? imageUrl;
  final double heroHeight;
  final Widget? trailing;
  final VoidCallback? onBack;
  final Widget child;

  static const double _overlap = 28;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top + 8;
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SizedBox.expand(
        child: Stack(
          children: [
            // صورة الواجهة العلوية
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: heroHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (hasImage)
                    AppNetworkImage(url: imageUrl!)
                  else
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [
                            AppColors.primaryLight,
                            AppColors.primaryDark,
                          ],
                        ),
                      ),
                    ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.black.withValues(alpha: 0.55),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // عنوان الصفحة
            Positioned(
              top: 0,
              height: heroHeight - _overlap - 10,
              left: 24,
              right: 24,
              child: Align(
                alignment: AlignmentDirectional.bottomEnd,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.end,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.h1.copyWith(
                        color: AppColors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        shadows: const [
                          Shadow(
                            blurRadius: 12,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.goldLight,
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // ورقة المحتوى: تتمدد حتى أسفل الشاشة
            Positioned(
              top: heroHeight - _overlap,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: AppRadius.sheetTop,
                ),
                child: ClipRRect(
                  borderRadius: AppRadius.sheetTop,
                  child: child,
                ),
              ),
            ),

            // زر الرجوع
            PositionedDirectional(
              top: top,
              start: 16,
              child: AppBackButton(onTap: onBack),
            ),

            if (trailing != null)
              PositionedDirectional(
                top: top,
                end: 16,
                child: trailing!,
              ),
          ],
        ),
      ),
    );
  }
}
