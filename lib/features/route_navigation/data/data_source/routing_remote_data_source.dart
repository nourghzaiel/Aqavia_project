import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_failure.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// TODO:
/// - طلب المسار من OSRM (AppConstants.osrmBaseUrl)
/// - التعامل مع timeout وعدم وجود إنترنت
abstract class RoutingRemoteDataSource {
  Future<RouteInfo> fetchRoute({required LatLng from, required LatLng to});
}

class RoutingRemoteDataSourceImpl implements RoutingRemoteDataSource {
  RoutingRemoteDataSourceImpl(this._client);

  final http.Client _client;

  @override
  Future<RouteInfo> fetchRoute({
    required LatLng from,
    required LatLng to,
  }) async {
    final url = Uri.parse(
      '${AppConstants.osrmBaseUrl}/'
      '${from.longitude},${from.latitude};'
      '${to.longitude},${to.latitude}'
      '?overview=full&geometries=geojson',
    );
    try {
      final response = await _client
          .get(url)
          .timeout(AppConstants.networkTimeout);
      if (response.statusCode == 503 || response.statusCode == 502) {
        throw RouteNoConnectionException();
      }
      if (response.statusCode >= 500) {
        throw RouteServerException();
      }
      if (response.statusCode != 200) throw RouteServerException();
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['code'] == 'NoRoute') throw RouteNotFoundException();
      return RouteInfo.fromOsrmJson(json);
    } on RouteNoConnectionException {
      rethrow;
    } on RouteNotFoundException {
      rethrow;
    } on RouteServerException {
      rethrow;
    } on http.ClientException {
      throw RouteNoConnectionException();
    } on FormatException {
      throw RouteServerException();
    } catch (_) {
      throw RouteServerException();
    }
  }
}
