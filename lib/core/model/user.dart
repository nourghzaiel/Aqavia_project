import 'package:equatable/equatable.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - id, name, email, phone ... (بيانات تجريبية)
/// - fromJson / toJson (بيتخزن محلياً)
class User extends Equatable {
  const User();

  @override
  List<Object?> get props => [];
}
