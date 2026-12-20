import 'package:hawalayk/features/places/data/data_source/places_local_data_source.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'package:hawalayk/features/places/data/RepositoryImplementation/places_repository_impl.dart';
import 'package:hawalayk/features/places/presentation/manager/places_cubit.dart';
import 'package:hawalayk/features/search/presentation/manager/search_cubit.dart';
import 'package:hawalayk/features/filters/presentation/manager/filters_cubit.dart';
import 'package:hawalayk/core/di/injection_container.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// تسجيل الـ dependencies الخاصة بفيتشرك (كل واحد بيعدّل ملفو بس = ما في تضارب Git).
/// - data source / repository  → registerLazySingleton
/// - Cubit عام (مشترك بين شاشات)  → registerLazySingleton
/// - Cubit خاص بشاشة وحدة        → registerFactory
void registerPlacesDependencies() {
  sl.registerLazySingleton<PlacesLocalDataSource>(() => PlacesLocalDataSourceImpl());
  sl.registerLazySingleton<PlacesRepository>(() => PlacesRepositoryImpl(sl()));
  sl.registerLazySingleton<PlacesCubit>(() => PlacesCubit(sl()));

  // البحث والفلاتر
  sl.registerLazySingleton<SearchCubit>(() => SearchCubit(sl()));
  sl.registerLazySingleton<FiltersCubit>(() => FiltersCubit());
}
