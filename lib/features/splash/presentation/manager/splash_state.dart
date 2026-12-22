import 'package:equatable/equatable.dart';

/// 👤 العضو 1 (App Core): [nextRoute] = null لحد ما نقرر الوجهة.
class SplashState extends Equatable {
  const SplashState({this.nextRoute});

  final String? nextRoute;

  @override
  List<Object?> get props => [nextRoute];
}
