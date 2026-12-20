import 'package:hawalayk/features/auth/data/data_source/auth_local_data_source.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/auth/data/RepositoryImplementation/auth_repository_impl.dart';
import 'package:hawalayk/features/auth/presentation/manager/auth_cubit.dart';
import 'package:hawalayk/features/favorites/data/data_source/favorites_local_data_source.dart';
import 'package:hawalayk/features/favorites/data/Repository/favorites_repository.dart';
import 'package:hawalayk/features/favorites/data/RepositoryImplementation/favorites_repository_impl.dart';
import 'package:hawalayk/features/favorites/presentation/manager/favorites_cubit.dart';
import 'package:hawalayk/features/profile/presentation/manager/profile_cubit.dart';
import 'package:hawalayk/features/notifications/data/data_source/notification_service.dart';
import 'package:hawalayk/core/di/injection_container.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// تسجيل الـ dependencies الخاصة بفيتشرك (كل واحد بيعدّل ملفو بس = ما في تضارب Git).
/// - data source / repository  → registerLazySingleton
/// - Cubit عام (مشترك بين شاشات)  → registerLazySingleton
/// - Cubit خاص بشاشة وحدة        → registerFactory
void registerUserDependencies() {
  // تسجيل الدخول
  sl.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl()));

  // المفضلة
  sl.registerLazySingleton<FavoritesLocalDataSource>(() => FavoritesLocalDataSourceImpl(sl()));
  sl.registerLazySingleton<FavoritesRepository>(() => FavoritesRepositoryImpl(sl()));
  sl.registerLazySingleton<FavoritesCubit>(() => FavoritesCubit(sl()));

  // البروفايل (بيعتمد على AuthRepository + BookingsRepository تبع العضو 1 + FavoritesRepository)
  sl.registerLazySingleton<ProfileCubit>(() => ProfileCubit(sl(), sl(), sl()));

  // الإشعارات
  sl.registerLazySingleton<NotificationService>(() => NotificationServiceImpl());
}
