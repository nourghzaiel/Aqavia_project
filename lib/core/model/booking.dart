import 'package:equatable/equatable.dart';

enum BookingStatus { pending, confirmed, cancelled }

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐️ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - id, placeId, placeName, date, time, guests, depositAmount, status, createdAt
/// - fromJson / toJson (لأنو بيتخزن محلياً)
class Booking extends Equatable {
  const Booking({
    required this.id,
    required this.placeId,
    required this.placeName,
    required this.date,
    required this.time,
    required this.guests,
    required this.depositAmount,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String placeId;
  final String placeName;
  final DateTime date;
  final String time;
  final int guests;
  final double depositAmount;
  final BookingStatus status;
  final DateTime createdAt;

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    id: json['id'] as String,
    placeId: json['placeId'] as String,
    placeName: json['placeName'] as String,
    date: DateTime.parse(json['date'] as String),
    time: json['time'] as String,
    guests: json['guests'] as int,
    depositAmount: (json['depositAmount'] as num).toDouble(),
    status: BookingStatus.values.byName(json['status'] as String),
    createdAt: DateTime.parse(json['createdAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'placeId': placeId,
    'placeName': placeName,
    'date': date.toIso8601String(),
    'time': time,
    'guests': guests,
    'depositAmount': depositAmount,
    'status': status.name,
    'createdAt': createdAt.toIso8601String(),
  };

  @override
  List<Object?> get props => [
    id,
    placeId,
    placeName,
    date,
    time,
    guests,
    depositAmount,
    status,
    createdAt,
  ];
}
