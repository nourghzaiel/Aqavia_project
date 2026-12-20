import 'package:equatable/equatable.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - id, placeId, placeName, date, time, guests, depositAmount, status, createdAt
/// - fromJson / toJson (لأنو بيتخزن محلياً)
class Booking extends Equatable {
  const Booking();

  @override
  List<Object?> get props => [];
}
