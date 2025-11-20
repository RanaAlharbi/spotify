import 'package:clean_architecture_bloc_pattern/features/auth/domain/entities/auth_entity.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/domain/repositories/auth_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthUseCase {
  final AuthRepositoryDomain authRepo;

  AuthUseCase({required this.authRepo});

Future<AuthEntity> signIn(String email, String password) async {
  return await authRepo.signIn(email: email, password: password);
}

  Future<void> signUp(String fullName, String email, String password) async {
    await authRepo.signup(email: email, password: password, fullName: fullName);
  }

 
  Future<void> signOut() async {
    await authRepo.signOut();
  }

  
  Future<void> resetPassword(String email) async {
    await authRepo.resetPassword(email: email);
  }
}
