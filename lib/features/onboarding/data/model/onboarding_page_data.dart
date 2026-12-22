import 'package:equatable/equatable.dart';

/// نوع الرسمة (Illustration) يلي بتنعرض بالصفحة التعريفية
enum OnboardingArt { map, placeCard, route, features, start }

/// بيانات صفحة تعريفية وحدة (نص + رسمة + خلفية).
class OnboardingPageData extends Equatable {
  const OnboardingPageData({
    required this.title,
    required this.subtitle,
    required this.art,
    required this.background,
  });

  final String title;
  final String subtitle;
  final OnboardingArt art;

  /// مسار صورة الخلفية بالـ assets
  final String background;

  @override
  List<Object?> get props => [title, subtitle, art, background];
}
