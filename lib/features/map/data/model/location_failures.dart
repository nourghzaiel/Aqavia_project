import 'package:hawalayk/core/error/failure.dart';

enum LocationIssue {
  permissionDenied,
  permissionDeniedForever,
  serviceDisabled,
  unknown,
}

class LocationFailure extends Failure {
  const LocationFailure(this.issue, [super.message = 'تعذّر تحديد موقعك']);

  final LocationIssue issue;

  @override
  List<Object?> get props => [issue, message];
}
