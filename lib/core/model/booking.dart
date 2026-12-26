import 'package:equatable/equatable.dart';

import 'package:hawalayk/core/func/date_helper.dart';

/// confirmed = حجز مؤكد بعد نجاح دفع العربون، cancelled = ملغي
enum BookingStatus { confirmed, cancelled }

/// ⭐ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// الحجز بينحفظ محلياً (SharedPreferences) ومربوط بالمستخدم عن طريق [userId].
///
/// - [date]: تاريخ الحجز (بدون وقت)
/// - [time]: وقت الحجز بصيغة 24 ساعة "HH:mm" (مثلاً "19:00")
/// - [depositAmount]: العربون المدفوع (محاكاة)
class Booking extends Equatable {
  const Booking({
    required this.id,
    required this.userId,
    required this.placeId,
    required this.placeName,
    required this.placeImage,
    required this.date,
    required this.time,
    required this.guests,
    required this.depositAmount,
    required this.createdAt,
    this.status = BookingStatus.confirmed,
    this.transactionId = '',
  });

  final String transactionId;

  final String id;
  final String userId;
  final String placeId;
  final String placeName;

  /// أول صورة للمكان (فاضية إذا ما في صور)
  final String placeImage;
  final DateTime date;
  final String time;
  final int guests;
  final double depositAmount;
  final DateTime createdAt;
  final BookingStatus status;

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    id: json['id'] as String,
    userId: json['userId'] as String,
    placeId: json['placeId'] as String,
    placeName: json['placeName'] as String,
    placeImage: json['placeImage'] as String? ?? '',
    date: dateOnly(DateTime.parse(json['date'] as String)),
    time: json['time'] as String,
    guests: json['guests'] as int,
    depositAmount: (json['depositAmount'] as num).toDouble(),
    createdAt: DateTime.parse(json['createdAt'] as String),
    status: BookingStatus.values.byName(json['status'] as String),
    transactionId: json['transactionId'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'placeId': placeId,
    'placeName': placeName,
    'placeImage': placeImage,
    'date': date.toIso8601String(),
    'time': time,
    'guests': guests,
    'depositAmount': depositAmount,
    'createdAt': createdAt.toIso8601String(),
    'status': status.name,
    'transactionId': transactionId,
  };

  Booking copyWith({BookingStatus? status}) => Booking(
    id: id,
    userId: userId,
    placeId: placeId,
    placeName: placeName,
    placeImage: placeImage,
    date: date,
    time: time,
    guests: guests,
    depositAmount: depositAmount,
    createdAt: createdAt,
    status: status ?? this.status,
    transactionId: transactionId,
  );

  /// تاريخ ووقت بداية الحجز
  DateTime get startsAt {
    final parts = time.split(':');
    final hour = int.tryParse(parts.first) ?? 0;
    final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  /// حجز نشط = مؤكد (مو ملغي) وما فات وقتو
  bool isActiveAt(DateTime now) =>
      status == BookingStatus.confirmed && startsAt.isAfter(now);

  bool get isActive => isActiveAt(DateTime.now());

  /// رقم مرجعي قصير للعرض (آخر 6 خانات من الـ id)
  String get reference {
    final tail = id.length > 6 ? id.substring(id.length - 6) : id;
    return 'HW-${tail.toUpperCase()}';
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    placeId,
    placeName,
    placeImage,
    date,
    time,
    guests,
    depositAmount,
    createdAt,
    status,
    transactionId,
  ];
}
