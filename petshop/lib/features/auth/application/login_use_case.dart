import 'package:petshop/features/auth/domain/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  const LoginUseCase({required this.repository});

  Future<void> execute(String email, String password) {
    return repository.login(email.trim(), password);
  }
}
