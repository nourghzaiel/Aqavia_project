import 'package:equatable/equatable.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐️ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - id, placeId, name, description, price, category, imageUrl
/// - fromJson / toJson
class MenuItem extends Equatable {
  const MenuItem({
    required this.id,
    required this.placeId,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
  });

  final String id;
  final String placeId;
  final String name;
  final String description;
  final double price;
  final String category;
  final String imageUrl;

  factory MenuItem.fromJson(Map<String, dynamic> json) => MenuItem(
    id: json['id'] as String,
    placeId: json['placeId'] as String,
    name: json['name'] as String,
    description: json['description'] as String,
    price: (json['price'] as num).toDouble(),
    category: json['category'] as String,
    imageUrl: json['imageUrl'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'placeId': placeId,
    'name': name,
    'description': description,
    'price': price,
    'category': category,
    'imageUrl': imageUrl,
  };

  @override
  List<Object?> get props => [
    id,
    placeId,
    name,
    description,
    price,
    category,
    imageUrl,
  ];
}
