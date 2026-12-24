import 'package:hawalayk/core/error/failure.dart';

/// أخطاء خاصة بالمسارات (حطيتها هون حتى ما نعدّل على core/error/failure.dart)
class NoInternetFailure extends Failure {
  const NoInternetFailure([
    super.message = 'تأكد من اتصالك بالإنترنت وحاول مرة ثانية',
  ]);
}

class NoRouteFailure extends Failure {
  const NoRouteFailure([
    super.message = 'ما لقينا مسار بين موقعك وهالمكان',
  ]);
}
