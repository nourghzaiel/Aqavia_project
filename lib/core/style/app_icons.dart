import 'package:flutter/material.dart';

/// كل الأيقونات والأسهم بمكان واحد. غيّروها من هون بس.
/// ملاحظة: أسهم back/forward/chevron بتنعكس تلقائياً مع RTL.
abstract class AppIcons {
  // أسهم
  static const IconData back = Icons.arrow_back_ios_new_rounded;
  static const IconData next = Icons.arrow_forward_ios_rounded;
  static const IconData expand = Icons.keyboard_arrow_down_rounded;
  static const IconData collapse = Icons.keyboard_arrow_up_rounded;
  static const IconData navigation = Icons.navigation_rounded; // سهم الاتجاه
  static const IconData directions = Icons.directions_rounded;

  // الخريطة
  static const IconData myLocation = Icons.my_location_rounded;
  static const IconData pin = Icons.location_on_rounded;
  static const IconData map = Icons.map_outlined;

  // الأماكن
  static const IconData cafe = Icons.local_cafe_rounded;
  static const IconData restaurant = Icons.restaurant_rounded;

  // عام
  static const IconData search = Icons.search_rounded;
  static const IconData filter = Icons.tune_rounded;
  static const IconData favorite = Icons.favorite_rounded;
  static const IconData favoriteBorder = Icons.favorite_border_rounded;
  static const IconData star = Icons.star_rounded;
  static const IconData share = Icons.ios_share_rounded;
  static const IconData phone = Icons.call_rounded;
  static const IconData home = Icons.home_rounded;
  static const IconData profile = Icons.person_rounded;
  static const IconData notifications = Icons.notifications_none_rounded;
  static const IconData clock = Icons.access_time_rounded;
  static const IconData menuBook = Icons.menu_book_rounded;
  static const IconData calendar = Icons.calendar_month_rounded;
  static const IconData people = Icons.people_alt_outlined;
  static const IconData close = Icons.close_rounded;
  static const IconData check = Icons.check_rounded;
  static const IconData verified = Icons.verified_rounded;

  // أيقونات الفلاتر
  static const IconData noHookah = Icons.smoke_free_rounded;
  static const IconData family = Icons.family_restroom_rounded;
  static const IconData study = Icons.laptop_mac_rounded;
  static const IconData kids = Icons.child_care_rounded;
}
