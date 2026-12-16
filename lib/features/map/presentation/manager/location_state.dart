import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class LocationState extends Equatable {
  const LocationState({this.status = ViewStatus.initial});

  final ViewStatus status;

  @override
  List<Object?> get props => [status];
}
