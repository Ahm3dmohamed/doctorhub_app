import 'package:doctorhub_app/features/home/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit for Home screen UI state — strictly UI-only.
/// No domain logic, no network calls.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());
}
