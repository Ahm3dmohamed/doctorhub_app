import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

/// Cubit responsible for managing only UI interactions (toggle password, remember me).
class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  /// Toggles password text visibility.
  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  /// Toggles remember me checkbox state.
  void toggleRememberMe() {
    emit(state.copyWith(rememberMe: !state.rememberMe));
  }
}
