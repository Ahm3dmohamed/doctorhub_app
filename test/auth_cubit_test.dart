import 'dart:async';
import 'package:doctorhub_app/features/auth/data/models/app_user_model.dart';
import 'package:doctorhub_app/features/auth/domain/entities/app_user.dart';
import 'package:doctorhub_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/login_state.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/register_cubit.dart';
import 'package:doctorhub_app/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Mock implementation of AuthRepository for unit testing without live Supabase connection
class MockAuthRepository implements AuthRepository {
  final _controller = StreamController<AuthState>.broadcast();
  AppUser? mockUser;
  bool shouldFail = false;
  bool requiresEmailConfirmation = false;
  String errorMessage = 'Invalid email or password. Please try again.';

  @override
  Stream<AuthState> get authStateChanges => _controller.stream;

  @override
  Session? get currentSession => mockUser != null
      ? Session(
          accessToken: 'fake_token',
          tokenType: 'bearer',
          user: User(
            id: mockUser!.id,
            appMetadata: {},
            userMetadata: {},
            aud: 'authenticated',
            createdAt: DateTime.now().toIso8601String(),
          ),
        )
      : null;

  @override
  User? get currentAuthUser => null;

  @override
  bool get isAuthenticated => mockUser != null;

  @override
  Future<AppUser?> getCurrentUserProfile() async {
    return mockUser;
  }

  @override
  Future<AppUser> signInWithPassword({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    await Future.delayed(Duration.zero);
    if (shouldFail) {
      throw AuthException(errorMessage);
    }
    final user = AppUser(
      id: 'mock-user-123',
      email: email,
      fullName: 'Dr. John Doe',
      phone: '+1234567890',
      role: 'patient',
      isEmailConfirmed: true,
    );
    mockUser = user;
    return user;
  }

  @override
  Future<AppUser> register({
    required String email,
    required String password,
    required String phone,
    String? fullName,
  }) async {
    await Future.delayed(Duration.zero);
    if (shouldFail) {
      throw AuthException(errorMessage);
    }
    final user = AppUser(
      id: 'mock-registered-user-456',
      email: email,
      fullName: fullName,
      phone: phone,
      role: 'patient',
      isEmailConfirmed: !requiresEmailConfirmation,
    );
    if (!requiresEmailConfirmation) {
      mockUser = user;
    }
    return user;
  }

  @override
  Future<void> signOut() async {
    mockUser = null;
  }

  @override
  Future<void> resetPassword({required String email}) async {
    if (shouldFail) {
      throw AuthException(errorMessage);
    }
  }
}

void main() {
  group('AppUserModel & AppUser Tests', () {
    test('AppUser role flags work correctly', () {
      const patient = AppUser(
        id: '1',
        email: 'patient@example.com',
        role: 'patient',
      );
      expect(patient.isPatient, isTrue);
      expect(patient.isDoctor, isFalse);
      expect(patient.isAdmin, isFalse);

      const doctor = AppUser(
        id: '2',
        email: 'doctor@example.com',
        role: 'doctor',
      );
      expect(doctor.isDoctor, isTrue);
      expect(doctor.isPatient, isFalse);
    });

    test('AppUserModel JSON parsing maps profile data accurately', () {
      final json = {
        'id': 'usr-789',
        'email': 'test@doctorhub.com',
        'full_name': 'Sarah Connor',
        'phone': '+1555123456',
        'avatar_url': 'https://example.com/avatar.png',
        'role': 'patient',
        'is_email_confirmed': true,
      };

      final model = AppUserModel.fromJson(json);
      expect(model.id, equals('usr-789'));
      expect(model.email, equals('test@doctorhub.com'));
      expect(model.fullName, equals('Sarah Connor'));
      expect(model.phone, equals('+1555123456'));
      expect(model.avatarUrl, equals('https://example.com/avatar.png'));
      expect(model.role, equals('patient'));
      expect(model.displayName, equals('Sarah Connor'));
      expect(model.firstName, equals('Sarah'));
    });
  });

  group('LoginCubit Tests', () {
    late MockAuthRepository mockRepo;
    late LoginCubit cubit;

    setUp(() {
      mockRepo = MockAuthRepository();
      cubit = LoginCubit(authRepository: mockRepo);
    });

    tearDown(() {
      cubit.close();
    });

    test('Initial state is correct', () {
      expect(cubit.state.isPasswordVisible, isFalse);
      expect(cubit.state.rememberMe, isFalse);
      expect(cubit.state.status, equals(AuthStatus.initial));
      expect(cubit.state.isLoading, isFalse);
    });

    test('Toggles password visibility and remember me', () {
      cubit.togglePasswordVisibility();
      expect(cubit.state.isPasswordVisible, isTrue);

      cubit.toggleRememberMe();
      expect(cubit.state.rememberMe, isTrue);
    });

    test('Successful login emits [loading, success]', () async {
      expectLater(
        cubit.stream.map((s) => s.status),
        emitsInOrder([AuthStatus.loading, AuthStatus.success]),
      );

      await cubit.login(email: 'test@doctorhub.com', password: 'password123');
      expect(cubit.state.status, equals(AuthStatus.success));
      expect(cubit.state.user?.email, equals('test@doctorhub.com'));
    });

    test('Failed login emits [loading, failure]', () async {
      mockRepo.shouldFail = true;
      mockRepo.errorMessage = 'Invalid email or password. Please try again.';

      expectLater(
        cubit.stream.map((s) => s.status),
        emitsInOrder([AuthStatus.loading, AuthStatus.failure]),
      );

      await cubit.login(email: 'wrong@example.com', password: 'wrongpassword');
      expect(cubit.state.status, equals(AuthStatus.failure));
      expect(cubit.state.errorMessage, contains('Invalid email or password'));
    });

    test('Unconfirmed email emits [loading, emailNotConfirmed]', () async {
      mockRepo.shouldFail = true;
      mockRepo.errorMessage =
          'Please verify your email address before logging in.';

      expectLater(
        cubit.stream.map((s) => s.status),
        emitsInOrder([AuthStatus.loading, AuthStatus.emailNotConfirmed]),
      );

      await cubit.login(
        email: 'unconfirmed@example.com',
        password: 'password123',
      );
      expect(cubit.state.status, equals(AuthStatus.emailNotConfirmed));
    });
  });

  group('RegisterCubit Tests', () {
    late MockAuthRepository mockRepo;
    late RegisterCubit cubit;

    setUp(() {
      mockRepo = MockAuthRepository();
      cubit = RegisterCubit(authRepository: mockRepo);
    });

    tearDown(() {
      cubit.close();
    });

    test('Initial state is correct', () {
      expect(cubit.state.isPasswordVisible, isFalse);
      expect(cubit.state.status, equals(RegisterStatus.initial));
    });

    test(
      'Successful registration without email confirmation requirement emits [loading, success]',
      () async {
        expectLater(
          cubit.stream.map((s) => s.status),
          emitsInOrder([RegisterStatus.loading, RegisterStatus.success]),
        );

        await cubit.register(
          email: 'new@doctorhub.com',
          password: 'securePassword123',
          phone: '+1234567890',
        );
        expect(cubit.state.status, equals(RegisterStatus.success));
      },
    );

    test(
      'Registration requiring email confirmation emits [loading, confirmationEmailSent]',
      () async {
        mockRepo.requiresEmailConfirmation = true;

        expectLater(
          cubit.stream.map((s) => s.status),
          emitsInOrder(
              [RegisterStatus.loading, RegisterStatus.confirmationEmailSent]),
        );

        await cubit.register(
          email: 'new@doctorhub.com',
          password: 'securePassword123',
          phone: '+1234567890',
        );
        expect(cubit.state.status,
            equals(RegisterStatus.confirmationEmailSent));
      },
    );

    test('Registration failure emits [loading, failure]', () async {
      mockRepo.shouldFail = true;
      mockRepo.errorMessage =
          'An account with this email already exists. Please log in.';

      expectLater(
        cubit.stream.map((s) => s.status),
        emitsInOrder([RegisterStatus.loading, RegisterStatus.failure]),
      );

      await cubit.register(
        email: 'existing@doctorhub.com',
        password: 'securePassword123',
        phone: '+1234567890',
      );
      expect(cubit.state.status, equals(RegisterStatus.failure));
      expect(cubit.state.errorMessage, contains('already exists'));
    });
  });
}
