import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/features/route_navigation/data/model/route_info.dart';

/// استثناءات داخلية بين الـ data source والـ repository
/// (الـ repository هو يلي بيحولها لـ Failure).
class RouteNoConnectionException implements Exception {
  const RouteNoConnectionException();
}

class RouteNotFoundException implements Exception {
  const RouteNotFoundException();
}

class RouteServerException implements Exception {
  const RouteServerException();
}

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// طلب المسار من خدمة OSRM العامة.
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
    final uri = Uri.parse(
      '${AppConstants.osrmBaseUrl}/'
      '${from.longitude},${from.latitude};${to.longitude},${to.latitude}'
      '?overview=full&geometries=geojson',
    );

    final http.Response response;
    try {
      response = await _client.get(uri).timeout(AppConstants.networkTimeout);
    } on SocketException {
      throw const RouteNoConnectionException();
    } on http.ClientException {
      throw const RouteNoConnectionException();
    } on TimeoutException {
      // النت بطيء جداً أو مقطوع: نفس تعامل "ما في إنترنت"
      throw const RouteNoConnectionException();
    }

    // OSRM أحياناً بيرجع كود الخطأ بالـ body مع status 400 (مثلاً NoRoute)
    // فمنقرأ الـ body قبل ما نحكم على الـ statusCode.
    Map<String, dynamic>? body;
    try {
      body = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    } catch (_) {
      body = null;
    }

    final code = body?['code'];
    if (code == 'NoRoute' || code == 'NoSegment') {
      throw const RouteNotFoundException();
    }
    if (response.statusCode != 200 || body == null || code != 'Ok') {
      throw const RouteServerException();
    }

    final routes = body['routes'] as List<dynamic>?;
    if (routes == null || routes.isEmpty) {
      throw const RouteNotFoundException();
    }

    return RouteInfo.fromOsrmJson(routes.first as Map<String, dynamic>);
  }
}
