import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:hawalayk/core/model/menu_item.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/app_assets.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - قراءة assets/mock/places.json بـ rootBundle وتحويلها لـ Place و MenuItem
/// - إنشاء ملفات JSON (أسماء، أنواع، وصف، صور، إحداثيات، تقييمات، حالة، منيو، خصائص)
abstract class PlacesLocalDataSource {
  Future<List<Place>> getPlaces();
  Future<List<MenuItem>> getMenuItems();
}

class PlacesLocalDataSourceImpl implements PlacesLocalDataSource {
  PlacesLocalDataSourceImpl();

  @override
  Future<List<Place>> getPlaces() async {
    final text = await rootBundle.loadString(AppAssets.placesJson);
    final list = (jsonDecode(text) as List).cast<Map<String, dynamic>>();
    return list.map(Place.fromJson).toList();
  }

  @override
  Future<List<MenuItem>> getMenuItems() async {
    final text = await rootBundle.loadString(AppAssets.menuJson);
    final list = (jsonDecode(text) as List).cast<Map<String, dynamic>>();
    return list.map(MenuItem.fromJson).toList();
  }
}
