import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class SearchState extends Equatable {
  const SearchState({
    this.status = ViewStatus.initial,
    this.query = '',
    this.results = const [],
    this.errorMessage,
  });

  final ViewStatus status;
  final String query;
  final List<Place> results;
  final String? errorMessage;

  /// لا توجد نتائج
  bool get hasNoResults =>
      status == ViewStatus.success && query.isNotEmpty && results.isEmpty;

  SearchState copyWith({
    ViewStatus? status,
    String? query,
    List<Place>? results,
    String? errorMessage,
  }) => SearchState(
    status: status ?? this.status,
    query: query ?? this.query,
    results: results ?? this.results,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [status, query, results, errorMessage];
}
