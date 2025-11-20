import 'package:clean_architecture_bloc_pattern/features/auth/data/datasources/data_source.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/data/models/auth_model.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/domain/entities/auth_entity.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/domain/repositories/auth_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepositoryDomain)
class RepoDateSource  implements AuthRepositoryDomain {
  final BaseDataSource dataSource;

  RepoDateSource ({required this.dataSource});
  @override
  Future<AuthModel> signIn({required String email, required String password})
   async {
    return await dataSource.signIn(email: email, password: password);
  }

  @override
  Future<void> signup({required String email, required String password, required String fullName}) 
  async {
    await dataSource.signup(
      email: email,
      password: password,
      fullName: fullName,
    );
  }
    @override
  Future<void> resetPassword({required String email}) async {
    await dataSource.resetPassword(email: email);
  }


  @override
  Future<void> signOut() async {
    await dataSource.signOut();
  }

  

 
}
