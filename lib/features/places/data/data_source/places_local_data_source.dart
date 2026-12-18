import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/app_assets.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// قراءة assets/mock/places.json وتحويلها لـ Place.
/// ⚠️ نسخة مبدئية (تكفي لتشغيل الخريطة): العضو 4 بيكمّلها (المينيو، ملفات إضافية...).
abstract class PlacesLocalDataSource {
  Future<List<Place>> getPlaces();
}

class PlacesLocalDataSourceImpl implements PlacesLocalDataSource {
  PlacesLocalDataSourceImpl();

  @override
  Future<List<Place>> getPlaces() async {
    final raw = await rootBundle.loadString(AppAssets.placesJson);
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => Place.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }
}
