import 'package:hawalayk/features/route_navigation/data/data_source/routing_remote_data_source.dart';
import 'package:hawalayk/features/route_navigation/data/data_source/user_position_data_source.dart';
import 'package:hawalayk/features/route_navigation/data/Repository/route_repository.dart';
import 'package:hawalayk/features/route_navigation/data/RepositoryImplementation/route_repository_impl.dart';
import 'package:hawalayk/features/route_navigation/presentation/manager/route_cubit.dart';
import 'package:hawalayk/core/di/injection_container.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// تسجيل الـ dependencies الخاصة بفيتشرك (كل واحد بيعدّل ملفو بس = ما في تضارب Git).
/// - data source / repository  → registerLazySingleton
/// - Cubit عام (مشترك بين شاشات)  → registerLazySingleton
/// - Cubit خاص بشاشة وحدة        → registerFactory
void registerRouteDependencies() {
  sl.registerLazySingleton<RoutingRemoteDataSource>(() => RoutingRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<UserPositionDataSource>(() => UserPositionDataSourceImpl());
  sl.registerLazySingleton<RouteRepository>(() => RouteRepositoryImpl(sl(), sl()));
  sl.registerLazySingleton<RouteCubit>(() => RouteCubit(sl()));
}
