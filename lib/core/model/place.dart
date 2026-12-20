import 'package:equatable/equatable.dart';

enum PlaceType { restaurant, cafe }

enum PlaceStatus { open, closed }

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐️ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - الحقول المتفق عليها: id, name, type (مطعم/كافيه), lat, lng, rating, description, images, status (مفتوح/مغلق), خصائص (familyFriendly, noHookah, studyFriendly...)
/// - fromJson / toJson / copyWith
/// - PlaceType enum (restaurant, cafe)
class Place extends Equatable {
  const Place({
    required this.id,
    required this.name,
    required this.type,
    required this.lat,
    required this.lng,
    required this.rating,
    required this.description,
    required this.images,
    required this.status,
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
  final PlaceStatus status;
  final bool familyFriendly;
  final bool noHookah;
  final bool studyFriendly;

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    id: json['id'] as String,
    name: json['name'] as String,
    type: PlaceType.values.byName(json['type'] as String),
    lat: (json['lat'] as num).toDouble(),
    lng: (json['lng'] as num).toDouble(),
    rating: (json['rating'] as num).toDouble(),
    description: json['description'] as String,
    images: List<String>.from(json['images'] as List),
    status: PlaceStatus.values.byName(json['status'] as String),
    familyFriendly: json['familyFriendly'] as bool? ?? false,
    noHookah: json['noHookah'] as bool? ?? false,
    studyFriendly: json['studyFriendly'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type.name,
    'lat': lat,
    'lng': lng,
    'rating': rating,
    'description': description,
    'images': images,
    'status': status.name,
    'familyFriendly': familyFriendly,
    'noHookah': noHookah,
    'studyFriendly': studyFriendly,
  };

  Place copyWith({
    String? id,
    String? name,
    PlaceType? type,
    double? lat,
    double? lng,
    double? rating,
    String? description,
    List<String>? images,
    PlaceStatus? status,
    bool? familyFriendly,
    bool? noHookah,
    bool? studyFriendly,
  }) => Place(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    rating: rating ?? this.rating,
    description: description ?? this.description,
    images: images ?? this.images,
    status: status ?? this.status,
    familyFriendly: familyFriendly ?? this.familyFriendly,
    noHookah: noHookah ?? this.noHookah,
    studyFriendly: studyFriendly ?? this.studyFriendly,
  );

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
