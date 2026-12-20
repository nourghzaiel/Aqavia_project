import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/util/view_status.dart';

class AuthState extends Equatable {
  const AuthState({this.status = ViewStatus.initial});

  final ViewStatus status;

  @override
  List<Object?> get props => [status];
}
