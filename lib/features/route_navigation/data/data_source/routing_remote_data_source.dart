import 'package:http/http.dart' as http;

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// TODO:
/// - طلب المسار من OSRM (AppConstants.osrmBaseUrl)
/// - التعامل مع timeout وعدم وجود إنترنت
abstract class RoutingRemoteDataSource {
  // TODO: عرّفوا العمليات المطلوبة هون
}

class RoutingRemoteDataSourceImpl implements RoutingRemoteDataSource {
  RoutingRemoteDataSourceImpl(this._client);

  // ignore: unused_field
  final http.Client _client;
}
