
import 'package:clean_architecture_bloc_pattern/features/auth/domain/entities/auth_entity.dart';

abstract class AuthRepositoryDomain {

  // Login 
  Future<AuthEntity> signIn({ required String email,required  String password});

  // sign up 
    Future<void> signup({
    required String email,
    required String password,
    required String fullName,
    
  });

  // Logout
  Future<void> signOut();
 

 Future<void> resetPassword({required String email});
 

}



