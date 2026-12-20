import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

/// لا يوجد إنترنت أو انتهت المهلة
class RouteNetworkException implements Exception {
  const RouteNetworkException();
}

/// OSRM ما لقي مسار بين النقطتين
class RouteNotFoundException implements Exception {
  const RouteNotFoundException();
}

/// رد غير متوقع من السيرفر
class RouteServerException implements Exception {
  const RouteServerException([this.statusCode]);
  final int? statusCode;
}

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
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
    // OSRM بياخد (lng,lat) مو (lat,lng)
    final coords =
        '${from.longitude},${from.latitude};${to.longitude},${to.latitude}';
    final uri = Uri.parse(
      '${AppConstants.osrmBaseUrl}/$coords?overview=full&geometries=geojson',
    );

    final response = await _get(uri);

    final Map<String, dynamic> body;
    try {
      body = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    } catch (_) {
      throw RouteServerException(response.statusCode);
    }

    // OSRM بيرجع الكود بالـ body حتى لو الـ status مو 200
    final code = body['code'];
    if (code == 'NoRoute' || code == 'NoSegment') {
      throw const RouteNotFoundException();
    }
    if (response.statusCode != 200 || code != 'Ok') {
      throw RouteServerException(response.statusCode);
    }

    try {
      return RouteInfo.fromOsrmJson(body);
    } catch (_) {
      throw RouteServerException(response.statusCode);
    }
  }

  Future<http.Response> _get(Uri uri) async {
    try {
      return await _client.get(uri).timeout(AppConstants.networkTimeout);
    } on TimeoutException {
      throw const RouteNetworkException();
    } on SocketException {
      throw const RouteNetworkException();
    } on http.ClientException {
      throw const RouteNetworkException();
    }
  }
}
