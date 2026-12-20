import 'package:equatable/equatable.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - id, placeId, name, description, price, category, imageUrl
/// - fromJson / toJson
class MenuItem extends Equatable {
  const MenuItem();

  @override
  List<Object?> get props => [];
}
