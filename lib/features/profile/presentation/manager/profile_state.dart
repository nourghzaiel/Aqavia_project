import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/model/user.dart';
import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// حالة شاشة الملف الشخصي (ViewModel state).
class ProfileState extends Equatable {
  const ProfileState({
    this.status = ViewStatus.initial,
    this.user,
    this.bookingsCount = 0,
    this.seatsCount = 0,
    this.favoritesCount = 0,
    this.avatarPath,
    this.bookings = const [],
  });

  /// كل حجوزات المستخدم (نشطة وسابقة وملغية)
  final List<Booking> bookings;

  final ViewStatus status;

  /// مسار صورة الملف الشخصي المحفوظة محلياً
  final String? avatarPath;

  /// المستخدم الحالي (null إذا ما في بيانات محفوظة)
  final User? user;

  /// عدد الحجوزات وعدد المقاعد المحجوزة (من BookingsRepository تبع العضو 1)
  final int bookingsCount;
  final int seatsCount;

  /// عدد الأماكن المفضلة
  final int favoritesCount;

  ProfileState copyWith({
    ViewStatus? status,
    User? user,
    int? bookingsCount,
    int? seatsCount,
    int? favoritesCount,
    String? avatarPath,
    List<Booking>? bookings,
  }) {
    return ProfileState(
      bookings: bookings ?? this.bookings,
      avatarPath: avatarPath ?? this.avatarPath,
      status: status ?? this.status,
      user: user ?? this.user,
      bookingsCount: bookingsCount ?? this.bookingsCount,
      seatsCount: seatsCount ?? this.seatsCount,
      favoritesCount: favoritesCount ?? this.favoritesCount,
    );
  }

  @override
  List<Object?> get props => [
        status,
        user,
        bookingsCount,
        seatsCount,
        favoritesCount,
        avatarPath,
        bookings,
      ];
}