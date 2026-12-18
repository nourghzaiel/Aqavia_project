import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/auth/data/data_source/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthLocalDataSource _dataSource;

  @override
  Future<void> login(String email) => _dataSource.saveLogin(email);

  @override
  Future<void> register(String name, String email, String phone) =>
      _dataSource.saveLogin(email, name: name, phone: phone);

  @override
  bool isLoggedIn() => _dataSource.isLoggedIn();
}
