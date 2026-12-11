import 'package:petshop/core/session_store.dart';
import 'package:petshop/features/auth/domain/auth_repository.dart';
import 'package:petshop/features/auth/infrastructure/remote/auth_api.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi api;
  final SessionStore session;

  const AuthRepositoryImpl({required this.api, required this.session});

  @override
  Future<void> login(String email, String password) async {
    session.token = await api.login(email, password);
  }
}
