import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class FavoritesState extends Equatable {
  const FavoritesState({this.status = ViewStatus.initial});

  final ViewStatus status;

  @override
  List<Object?> get props => [status];
}
