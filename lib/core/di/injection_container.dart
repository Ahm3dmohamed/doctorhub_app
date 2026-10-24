import 'package:doctorhub_app/core/config/supabase_config.dart';
import 'package:doctorhub_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:doctorhub_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/register_cubit.dart';
import 'package:doctorhub_app/features/profile/presenation/cubit/profile_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

/// Sets up all application dependencies using GetIt.
Future<void> setupDependencyInjection() async {
  // ── Core / External ────────────────────────────────────────────────────────
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  // Register SupabaseClient if initialized, or lazy provider
  sl.registerLazySingleton<SupabaseClient>(() {
    if (SupabaseConfig.isInitialized) {
      return SupabaseConfig.client;
    }
    return Supabase.instance.client;
  });

  // ── Authentication Feature ────────────────────────────────────────────────
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl<SupabaseClient>()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      prefs: sl<SharedPreferences>(),
    ),
  );

  // App-wide Auth Session Cubit (Singleton so entire app shares session state)
  sl.registerLazySingleton<AuthSessionCubit>(
    () => AuthSessionCubit(authRepository: sl<AuthRepository>()),
  );

  // Feature Cubits (Factory for fresh state per screen visit)
  sl.registerFactory<LoginCubit>(
    () => LoginCubit(authRepository: sl<AuthRepository>()),
  );

  sl.registerFactory<RegisterCubit>(
    () => RegisterCubit(authRepository: sl<AuthRepository>()),
  );

  sl.registerFactory<ProfileCubit>(
    () => ProfileCubit(authRepository: sl<AuthRepository>()),
  );
}
