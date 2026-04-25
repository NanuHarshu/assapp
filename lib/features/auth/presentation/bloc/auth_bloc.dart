import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baseapp/core/service_locator.dart';
import '../../domain/usecases/auth_usecases.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  late LoginUseCase loginUseCase;
  late SignupUseCase signupUseCase;

  AuthBloc() : super(AuthInitial()) {
    // Get use cases from service locator
    loginUseCase = ServiceLocator.loginUseCase;
    signupUseCase = ServiceLocator.signupUseCase;

    // Event handlers
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        await loginUseCase(event.email, event.password);
        emit(AuthSuccess());
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    on<SignupEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        await signupUseCase(event.email, event.password);
        emit(AuthSuccess());
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });
  }
}
