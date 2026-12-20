import 'package:hawalayk/core/model/user.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/auth/data/data_source/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthLocalDataSource _dataSource;

  @override
  Future<User> login(String email) => _dataSource.saveLogin(email);

  @override
  Future<User> register(String name, String email, String phone) =>
      _dataSource.saveLogin(email, name: name, phone: phone);

  @override
  User? getCurrentUser() => _dataSource.getCurrentUser();

  @override
  bool isLoggedIn() => _dataSource.isLoggedIn();

  @override
  Future<void> logout() => _dataSource.logout();

  @override
  Future<User> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) =>
      _dataSource.updateUser(name: name, email: email, phone: phone);

  @override
  String? getAvatarPath() => _dataSource.getAvatarPath();

  @override
  Future<String> setAvatar(String sourcePath) =>
      _dataSource.saveAvatar(sourcePath);
}
