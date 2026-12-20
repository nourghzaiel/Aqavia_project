import 'package:equatable/equatable.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الفلاتر الحالية.
/// TODO:
/// - مطاعم فقط / كافيهات فقط
/// - حسب التقييم
/// - حسب المسافة
/// - مناسب للعائلات
/// - خالٍ من الأراكيل
/// - مناسب للدراسة
/// - copyWith + دالة `apply(List<Place>)` ترجّع النتائج المفلترة
class PlaceFilter extends Equatable {
  const PlaceFilter();

  @override
  List<Object?> get props => [];
}
