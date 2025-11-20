import 'package:bloc/bloc.dart';
import 'package:clean_architecture_bloc_pattern/features/auth/domain/usecases/auth_use_case.dart';
import '../../domain/entities/auth_entity.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {

  final AuthUseCase authUseCase;

  AuthCubit({required this.authUseCase}) : super(AuthInitial());

  // Sign In
  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await authUseCase.signIn(email, password);
      emit(AuthSuccess(user));
    } catch (e) {
   
      emit(AuthFailure(e.toString()));
    }
  }

  // Sign Up
  Future<void> signUp(String fullName, String email, String password) async {
    emit(AuthLoading());
    try {
      await authUseCase.signUp(fullName, email, password);
      emit(AuthSignedUp());
    } catch (e) {
  
      emit(AuthFailure(e.toString()));
    }
  }

   Future<void> resetPassword(String email) async {
    emit(AuthLoading());
    try {
      await authUseCase.resetPassword(email);
      emit(AuthPasswordResetSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}


