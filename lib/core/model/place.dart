import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - الحقول المتفق عليها: id, name, type (مطعم/كافيه), lat, lng, rating, description, images, status (مفتوح/مغلق), خصائص (familyFriendly, noHookah, studyFriendly...)
/// - fromJson / toJson / copyWith
/// - PlaceType enum (restaurant, cafe)
enum PlaceType { restaurant, cafe }

class Place extends Equatable {
  const Place({
    required this.id,
    required this.name,
    required this.type,
    required this.lat,
    required this.lng,
    this.rating = 0,
    this.description = '',
    this.images = const [],
    this.status = '',
    this.familyFriendly = false,
    this.noHookah = false,
    this.studyFriendly = false,
  });

  final String id;
  final String name;
  final PlaceType type;
  final double lat;
  final double lng;
  final double rating;
  final String description;
  final List<String> images;
  final String status;
  final bool familyFriendly;
  final bool noHookah;
  final bool studyFriendly;

  LatLng get position => LatLng(lat, lng);

  factory Place.fromJson(Map<String, dynamic> json) {
    final typeValue = json['type']?.toString();
    return Place(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      type: typeValue == 'restaurant' ? PlaceType.restaurant : PlaceType.cafe,
      lat: (json['lat'] as num?)?.toDouble() ?? 0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      description: json['description']?.toString() ?? '',
      images: (json['images'] as List<dynamic>? ?? const [])
          .map((image) => image.toString())
          .toList(),
      status: json['status']?.toString() ?? '',
      familyFriendly: json['familyFriendly'] == true,
      noHookah: json['noHookah'] == true,
      studyFriendly: json['studyFriendly'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type.name,
    'lat': lat,
    'lng': lng,
    'rating': rating,
    'description': description,
    'images': images,
    'status': status,
    'familyFriendly': familyFriendly,
    'noHookah': noHookah,
    'studyFriendly': studyFriendly,
  };

  @override
  List<Object?> get props => [
    id,
    name,
    type,
    lat,
    lng,
    rating,
    description,
    images,
    status,
    familyFriendly,
    noHookah,
    studyFriendly,
  ];
}
