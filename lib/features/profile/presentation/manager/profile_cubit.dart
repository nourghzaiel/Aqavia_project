import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'package:hawalayk/features/favorites/data/Repository/favorites_repository.dart';
import 'profile_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - تعديل البيانات التجريبية (EditProfileView)
/// - عرض الحجوزات (من BookingsRepository تبع العضو 1) + حفظ مفتاح الإشعارات
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._auth, this._bookings, this._favorites)
      : super(const ProfileState());

  final AuthRepository _auth;
  final BookingsRepository _bookings;
  final FavoritesRepository _favorites;

  /// بتنحسب من جديد كل ما انفتحت الشاشة.
  void load() {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final user = _auth.getCurrentUser();
      final favorites = _favorites.getFavoriteIds().length;

      // الحجوزات النشطة للمستخدم الحالي (من BookingsRepository تبع العضو 1):
      // مؤكدة وما فات وقتها. المقاعد = مجموع عدد الأشخاص.
      final all = user == null
          ? <Booking>[]
          : _bookings.getBookings(user.id).fold<List<Booking>>(
              (_) => <Booking>[],
              (list) => list,
            );
      final bookings = all.where((b) => b.isActive).toList();

      emit(state.copyWith(
        status: ViewStatus.success,
        bookings: all,
        user: user,
        favoritesCount: favorites,
        bookingsCount: bookings.length,
        seatsCount: bookings.fold<int>(0, (sum, b) => sum + b.guests),
        avatarPath: _auth.getAvatarPath(),
      ));
    } catch (_) {
      emit(state.copyWith(status: ViewStatus.failure));
    }
  }

  /// حفظ الاسم والإيميل والهاتف (من شاشة تعديل الملف الشخصي)
  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    final user =
        await _auth.updateProfile(name: name, email: email, phone: phone);
    emit(state.copyWith(user: user));
  }

  /// بتنسخ الصورة المختارة لمجلد التطبيق وبتحفظ مسارها للمستخدم الحالي
  Future<void> changeAvatar(String sourcePath) async {
    final saved = await _auth.setAvatar(sourcePath);
    emit(state.copyWith(avatarPath: saved));
  }

  Future<void> cancelBooking(String id) async {
    await _bookings.cancelBooking(id);
    load();
  }

  Future<void> logout() async {
    await _auth.logout();
    // الـ Cubit مشترك (singleton): نصفّر بياناتو لحتى ما تضل بيانات المستخدم القديم
    emit(const ProfileState());
  }
}