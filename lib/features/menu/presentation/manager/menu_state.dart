import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class MenuState extends Equatable {
  const MenuState({this.status = ViewStatus.initial});

  final ViewStatus status;

  @override
  List<Object?> get props => [status];
}
