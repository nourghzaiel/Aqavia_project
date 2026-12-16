import 'package:hawalayk/features/map/data/data_source/location_data_source.dart';
import 'package:hawalayk/features/map/data/Repository/location_repository.dart';
import 'package:hawalayk/features/map/data/RepositoryImplementation/location_repository_impl.dart';
import 'package:hawalayk/features/map/presentation/manager/location_cubit.dart';
import 'package:hawalayk/features/map/presentation/manager/map_cubit.dart';
import 'package:hawalayk/core/di/injection_container.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// تسجيل الـ dependencies الخاصة بفيتشرك (كل واحد بيعدّل ملفو بس = ما في تضارب Git).
/// - data source / repository  → registerLazySingleton
/// - Cubit عام (مشترك بين شاشات)  → registerLazySingleton
/// - Cubit خاص بشاشة وحدة        → registerFactory
void registerMapDependencies() {
  sl.registerLazySingleton<LocationDataSource>(() => LocationDataSourceImpl());
  sl.registerLazySingleton<LocationRepository>(() => LocationRepositoryImpl(sl()));
  sl.registerLazySingleton<LocationCubit>(() => LocationCubit(sl()));
  sl.registerLazySingleton<MapCubit>(() => MapCubit());
}
