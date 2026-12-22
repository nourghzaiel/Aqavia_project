import 'package:hawalayk/core/di/injection_container.dart';
import 'package:hawalayk/features/onboarding/data/Repository/onboarding_repository.dart';
import 'package:hawalayk/features/onboarding/data/RepositoryImplementation/onboarding_repository_impl.dart';
import 'package:hawalayk/features/onboarding/data/data_source/onboarding_local_data_source.dart';
import 'package:hawalayk/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:hawalayk/features/splash/presentation/manager/splash_cubit.dart';

/// 👤 العضو 1 (App Core): السبلاش + الواجهات التعريفية.
void registerOnboardingDependencies() {
  sl.registerLazySingleton<OnboardingLocalDataSource>(() => OnboardingLocalDataSourceImpl(sl()));
  sl.registerLazySingleton<OnboardingRepository>(() => OnboardingRepositoryImpl(sl()));
  sl.registerFactory<OnboardingCubit>(() => OnboardingCubit(sl()));
  sl.registerFactory<SplashCubit>(() => SplashCubit(sl(), sl())); // OnboardingRepository + AuthRepository
}
