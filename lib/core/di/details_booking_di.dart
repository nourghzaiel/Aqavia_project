import 'package:hawalayk/features/place_details/presentation/manager/place_details_cubit.dart';
import 'package:hawalayk/features/menu/presentation/manager/menu_cubit.dart';
import 'package:hawalayk/features/booking/data/data_source/bookings_local_data_source.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'package:hawalayk/features/booking/data/RepositoryImplementation/bookings_repository_impl.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/booking_confirmation_cubit.dart';
import 'package:hawalayk/features/booking/presentation/manager/payment_cubit.dart';
import 'package:hawalayk/core/di/injection_container.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// تسجيل الـ dependencies الخاصة بفيتشرك (كل واحد بيعدّل ملفو بس = ما في تضارب Git).
/// - data source / repository  → registerLazySingleton
/// - Cubit عام (مشترك بين شاشات)  → registerLazySingleton
/// - Cubit خاص بشاشة وحدة        → registerFactory
void registerDetailsBookingDependencies() {
  // تفاصيل + منيو (خاص بكل شاشة)
  sl.registerFactory<PlaceDetailsCubit>(() => PlaceDetailsCubit(sl()));
  sl.registerFactory<MenuCubit>(() => MenuCubit(sl()));

  // الحجز (محلياً)
  sl.registerLazySingleton<BookingsLocalDataSource>(
    () => BookingsLocalDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<BookingsRepository>(
    () => BookingsRepositoryImpl(sl()),
  );
  sl.registerFactory<BookingCubit>(
    () => BookingCubit(sl()),
  ); //                   PlacesRepository
  sl.registerFactory<PaymentCubit>(
    () => PaymentCubit(sl(), sl()),
  ); //             BookingsRepository + AuthRepository
  sl.registerFactory<BookingConfirmationCubit>(
    () => BookingConfirmationCubit(sl()),
  );
}
