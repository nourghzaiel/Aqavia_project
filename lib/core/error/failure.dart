import 'package:equatable/equatable.dart';

/// أي خطأ بالتطبيق بيتحول لـ Failure (نفس فكرة Task 4)
abstract class Failure extends Equatable {
  const Failure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'تعذّر الاتصال بالسيرفر']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'تعذّر قراءة البيانات المحفوظة']);
}

class LocationFailure extends Failure {
  const LocationFailure([super.message = 'تعذّر تحديد موقعك']);
}

class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'صار خطأ غير متوقع']);
}

class NoInternetFailure extends Failure {
  const NoInternetFailure([super.message = 'لا يوجد اتصال بالإنترنت']);
}

class NoRouteFailure extends Failure {
  const NoRouteFailure([super.message = 'تعذّر العثور على مسار']);
}
