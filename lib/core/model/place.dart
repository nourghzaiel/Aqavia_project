import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

/// نوع المكان: مطعم أو كافيه
enum PlaceType {
  restaurant,
  cafe;

  /// اسم النوع بالعربي للعرض
  String get label => this == PlaceType.restaurant ? 'مطعم' : 'كافيه';

  static PlaceType fromString(String? value) {
    return PlaceType.values.firstWhere(
      (t) => t.name == value,
      orElse: () => PlaceType.restaurant,
    );
  }
}

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
///
/// الحقول: id, name, type (مطعم/كافيه), lat, lng, rating, description, images,
/// isOpen (مفتوح/مغلق), وخصائص (familyFriendly, noHookah, studyFriendly, kidsFriendly).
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
    this.isOpen = true,
    this.familyFriendly = false,
    this.noHookah = false,
    this.studyFriendly = false,
    this.kidsFriendly = false,
  });

  final String id;
  final String name;
  final PlaceType type;
  final double lat;
  final double lng;
  final double rating;
  final String description;
  final List<String> images;

  /// الحالة: مفتوح الآن (true) أو مغلق (false)
  final bool isOpen;

  // الخصائص (للفلاتر)
  final bool familyFriendly;
  final bool noHookah;
  final bool studyFriendly;
  final bool kidsFriendly;

  /// الموقع كـ LatLng جاهز للخريطة (الخريطة بتتعامل مع LatLng مو lat/lng منفصلين)
  LatLng get position => LatLng(lat, lng);

  bool get isCafe => type == PlaceType.cafe;
  bool get isRestaurant => type == PlaceType.restaurant;

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'].toString(),
      name: json['name'] as String,
      type: PlaceType.fromString(json['type'] as String?),
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      description: json['description'] as String? ?? '',
      images: (json['images'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
      isOpen: json['isOpen'] as bool? ?? true,
      familyFriendly: json['familyFriendly'] as bool? ?? false,
      noHookah: json['noHookah'] as bool? ?? false,
      studyFriendly: json['studyFriendly'] as bool? ?? false,
      kidsFriendly: json['kidsFriendly'] as bool? ?? false,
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
        'isOpen': isOpen,
        'familyFriendly': familyFriendly,
        'noHookah': noHookah,
        'studyFriendly': studyFriendly,
        'kidsFriendly': kidsFriendly,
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
    bool? isOpen,
    bool? familyFriendly,
    bool? noHookah,
    bool? studyFriendly,
    bool? kidsFriendly,
  }) {
    return Place(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      rating: rating ?? this.rating,
      description: description ?? this.description,
      images: images ?? this.images,
      isOpen: isOpen ?? this.isOpen,
      familyFriendly: familyFriendly ?? this.familyFriendly,
      noHookah: noHookah ?? this.noHookah,
      studyFriendly: studyFriendly ?? this.studyFriendly,
      kidsFriendly: kidsFriendly ?? this.kidsFriendly,
    );
  }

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
        isOpen,
        familyFriendly,
        noHookah,
        studyFriendly,
        kidsFriendly,
      ];
}
