import 'package:doctorhub_app/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit responsible for managing only UI interactions on the Register screen.
/// No registration logic, no validation, no API or repository calls.
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState());

  /// Toggles password text visibility.
  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }
}
