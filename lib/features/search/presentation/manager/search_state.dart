import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class SearchState extends Equatable {
  const SearchState({this.status = ViewStatus.initial});

  final ViewStatus status;

  @override
  List<Object?> get props => [status];
}
