import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الشاشة (ViewModel state). TODO: أضيفوا الحقول + copyWith
class SearchState extends Equatable {
  const SearchState({
    this.status = ViewStatus.initial,
    this.query = '',
    this.results = const [],
  });

  final ViewStatus status;
  final String query;
  final List<Place> results;

  SearchState copyWith({
    ViewStatus? status,
    String? query,
    List<Place>? results,
  }) => SearchState(
    status: status ?? this.status,
    query: query ?? this.query,
    results: results ?? this.results,
  );

  @override
  List<Object?> get props => [status, query, results];
}
