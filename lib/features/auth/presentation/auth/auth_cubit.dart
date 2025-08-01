import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthLoading());

  void startUpLogIn() async {
    emit(AuthStarterKitSuccess());
    // emit(AuthLoading());
    // await Future.delayed(Duration(seconds: 2));
    // if (username == 'admin' && password == 'admin') {
    //   emit(AuthStarterKitSuccess());
    // } else {
    //   emit(AuthFailed());
    // }
  }

  void logOut() => emit(AuthLoading());

  // void
}
