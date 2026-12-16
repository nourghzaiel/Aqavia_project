import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class RouteState extends Equatable {
  const RouteState({this.status = ViewStatus.initial});

  final ViewStatus status;

  @override
  List<Object?> get props => [status];
}
