import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class ProfileState extends Equatable {
  const ProfileState({this.status = ViewStatus.initial});

  final ViewStatus status;

  @override
  List<Object?> get props => [status];
}
