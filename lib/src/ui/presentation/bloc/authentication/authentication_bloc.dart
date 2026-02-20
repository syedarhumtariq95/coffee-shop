import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

import '../../resources/authentication/authentication_repository.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final repository = AuthenticationRepository();
  AuthenticationBloc() : super(AuthenticationInitial()) {
    on<LoginAnonymously>((event, emit) async {
      emit(AuthenticationLoading());

      try {
        final userCredential = await repository.loginAnonymously();

        if (userCredential.user != null) {
          emit(AuthenticationSuccess(user: userCredential.user!));
        } else {
          emit(AuthenticationFailure(message: "User is null"));
        }
      } catch (e) {
        emit(AuthenticationFailure(message: e.toString()));
      }
    });

    on<LogoutUser>((event, emit) async {
      await repository.logout();
      emit(AuthenticationInitial());
    });
  }
}
