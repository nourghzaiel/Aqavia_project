import 'package:hawalayk/core/error/failure.dart';

class NoInternetFailure extends Failure {
  const NoInternetFailure([super.message = 'تحقق من اتصالك بالإنترنت']);
}

class NoRouteFailure extends Failure {
  const NoRouteFailure([super.message = 'لم يتم العثور على مسار مناسب']);
}
