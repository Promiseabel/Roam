import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';

import '../../../fixtures/model_factories.dart';
import '../../../helpers/mocks.dart';

class MockStorage extends Mock implements Storage {}

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockStorage mockStorage;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockStorage = MockStorage();
    HydratedBloc.storage = mockStorage;

    when(() => mockStorage.read(any<String>())).thenReturn(null);
    when(
      () => mockStorage.write(any<String>(), any<dynamic>()),
    ).thenAnswer((_) async {});
    when(() => mockStorage.delete(any<String>())).thenAnswer((_) async {});
    when(() => mockStorage.clear()).thenAnswer((_) async {});
  });

  AuthCubit buildCubit() => AuthCubit(mockAuthRepository);

  group('AuthCubit', () {
    test('initial state is AuthState.initial()', () async {
      final cubit = buildCubit();
      expect(cubit.state, equals(const AuthState.initial()));
      await cubit.close();
    });

    // ── checkAuthStatus ────────────────────────────────────────────────────

    blocTest<AuthCubit, AuthState>(
      'checkAuthStatus emits [authenticated] when user exists',
      setUp: () {
        when(() => mockAuthRepository.getCurrentUser())
            .thenAnswer((_) async => TestFixtures.user());
      },
      build: buildCubit,
      act: (cubit) => cubit.checkAuthStatus(),
      expect: () => [
        AuthState.authenticated(user: TestFixtures.user()),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'checkAuthStatus emits [unauthenticated] when no user',
      setUp: () {
        when(() => mockAuthRepository.getCurrentUser())
            .thenAnswer((_) async => null);
      },
      build: buildCubit,
      act: (cubit) => cubit.checkAuthStatus(),
      expect: () => [
        const AuthState.unauthenticated(),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'checkAuthStatus emits [unauthenticated] on AppException',
      setUp: () {
        when(() => mockAuthRepository.getCurrentUser())
            .thenThrow(const AppException.network());
      },
      build: buildCubit,
      act: (cubit) => cubit.checkAuthStatus(),
      expect: () => [
        const AuthState.unauthenticated(),
      ],
    );

    // ── sendVerificationCode ───────────────────────────────────────────────

    blocTest<AuthCubit, AuthState>(
      'sendVerificationCode emits [initial, codeSent] on success',
      setUp: () {
        when(() => mockAuthRepository.sendVerificationCode(any<String>()))
            .thenAnswer((_) async => 'verification-123');
      },
      build: buildCubit,
      act: (cubit) => cubit.sendVerificationCode('+15551234567'),
      expect: () => [
        const AuthState.initial(),
        const AuthState.codeSent(verificationId: 'verification-123'),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'sendVerificationCode emits [initial, authenticated] on auto-verify',
      setUp: () {
        when(() => mockAuthRepository.sendVerificationCode(any<String>()))
            .thenAnswer((_) async => '');
        when(() => mockAuthRepository.getCurrentUser())
            .thenAnswer((_) async => TestFixtures.user());
      },
      build: buildCubit,
      act: (cubit) => cubit.sendVerificationCode('+15551234567'),
      expect: () => [
        const AuthState.initial(),
        AuthState.authenticated(user: TestFixtures.user()),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'sendVerificationCode emits [initial, error] on failure',
      setUp: () {
        when(() => mockAuthRepository.sendVerificationCode(any<String>()))
            .thenThrow(const AppException.auth(message: 'Invalid phone'));
      },
      build: buildCubit,
      act: (cubit) => cubit.sendVerificationCode('+15551234567'),
      expect: () => [
        const AuthState.initial(),
        const AuthState.error('Invalid phone'),
      ],
    );

    // ── verifyOtp ──────────────────────────────────────────────────────────

    blocTest<AuthCubit, AuthState>(
      'verifyOtp emits [verifying, authenticated] on success',
      setUp: () {
        when(
          () => mockAuthRepository.verifyOtp(
            verificationId: any<String>(named: 'verificationId'),
            smsCode: any<String>(named: 'smsCode'),
          ),
        ).thenAnswer((_) async => TestFixtures.user());
      },
      build: buildCubit,
      act: (cubit) => cubit.verifyOtp(
        verificationId: 'verification-123',
        smsCode: '123456',
      ),
      expect: () => [
        const AuthState.verifying(),
        AuthState.authenticated(user: TestFixtures.user()),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'verifyOtp emits [verifying, error] on failure',
      setUp: () {
        when(
          () => mockAuthRepository.verifyOtp(
            verificationId: any<String>(named: 'verificationId'),
            smsCode: any<String>(named: 'smsCode'),
          ),
        ).thenThrow(const AppException.auth(message: 'Invalid OTP'));
      },
      build: buildCubit,
      act: (cubit) => cubit.verifyOtp(
        verificationId: 'verification-123',
        smsCode: '000000',
      ),
      expect: () => [
        const AuthState.verifying(),
        const AuthState.error('Invalid OTP'),
      ],
    );

    // ── signOut ────────────────────────────────────────────────────────────

    blocTest<AuthCubit, AuthState>(
      'signOut emits [unauthenticated]',
      setUp: () {
        when(() => mockAuthRepository.signOut()).thenAnswer((_) async {});
      },
      build: buildCubit,
      act: (cubit) => cubit.signOut(),
      expect: () => [
        const AuthState.unauthenticated(),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'signOut emits [error] on failure',
      setUp: () {
        when(() => mockAuthRepository.signOut())
            .thenThrow(const AppException.network());
      },
      build: buildCubit,
      act: (cubit) => cubit.signOut(),
      expect: () => [
        const AuthState.error('Please check your internet connection.'),
      ],
    );

    // ── debugSignIn ────────────────────────────────────────────────────────

    blocTest<AuthCubit, AuthState>(
      'debugSignIn emits [initial, authenticated] on success',
      setUp: () {
        when(() => mockAuthRepository.debugSignIn())
            .thenAnswer((_) async => TestFixtures.user());
      },
      build: buildCubit,
      act: (cubit) => cubit.debugSignIn(),
      expect: () => [
        const AuthState.initial(),
        AuthState.authenticated(user: TestFixtures.user()),
      ],
    );

    // ── deleteAccount ──────────────────────────────────────────────────────

    blocTest<AuthCubit, AuthState>(
      'deleteAccount emits [unauthenticated]',
      setUp: () {
        when(() => mockAuthRepository.deleteAccount())
            .thenAnswer((_) async {});
      },
      build: buildCubit,
      act: (cubit) => cubit.deleteAccount(),
      expect: () => [
        const AuthState.unauthenticated(),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'deleteAccount emits [error] on failure',
      setUp: () {
        when(() => mockAuthRepository.deleteAccount())
            .thenThrow(const AppException.server(message: 'Delete failed'));
      },
      build: buildCubit,
      act: (cubit) => cubit.deleteAccount(),
      expect: () => [
        const AuthState.error('Delete failed'),
      ],
    );
  });
}
