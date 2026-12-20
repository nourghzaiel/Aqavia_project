import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/auth/data/data_source/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  // ignore: unused_field
  final AuthLocalDataSource _dataSource;
}
