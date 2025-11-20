import 'package:clean_architecture_bloc_pattern/features/auth/data/models/auth_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseDataSource {
  //sign in
  Future<AuthModel> signIn({required String email, required String password});

  // sign up
  Future<void> signup({
    required String email,
    required String password,
    required String fullName,
  });

  // Logout
  Future<void> signOut();

  //reset

  Future<void> resetPassword({required String email});
}

@LazySingleton(as: BaseDataSource)
class DatabaseDataSource implements BaseDataSource {
  final SupabaseClient supabase;

  DatabaseDataSource({required this.supabase});

  @override
  Future<void> signup({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final createUser = await supabase.auth.signUp(
      email: email,
      password: password,
    );

    if (createUser.user == null) {
      throw Exception('Failed to create user');
    }

    final userId = createUser.user!.id;

    await supabase.from('profiles').insert({
      'id': userId,
      'full_name': fullName,
    });
  }

  @override
  Future<AuthModel> signIn({
    required String email,
    required String password,
  }) async {
    await supabase.auth.signInWithPassword(email: email, password: password);

    final currentUser = supabase.auth.currentUser;
    if (currentUser == null) throw Exception('Login failed');

    return AuthModel(id: currentUser.id, email: currentUser.email ?? email);
  }

  @override
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  @override
  Future<void> resetPassword({required String email}) async {
    await supabase.auth.resetPasswordForEmail(
      email,
      redirectTo: 'myapp://reset-password',
    );
  }
}
