import 'package:hawalayk/features/onboarding/data/Repository/onboarding_repository.dart';
import 'package:hawalayk/features/onboarding/data/data_source/onboarding_local_data_source.dart';
import 'package:hawalayk/features/onboarding/data/model/onboarding_page_data.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._dataSource);

  final OnboardingLocalDataSource _dataSource;

  @override
  List<OnboardingPageData> getPages() => _dataSource.getPages();

  @override
  bool hasSeenOnboarding() => _dataSource.isSeen();

  @override
  Future<void> completeOnboarding() => _dataSource.setSeen();
}
