import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:roam/app.dart';
import 'package:roam/core/services/location_service.dart';
import 'package:roam/core/services/permission_service.dart';
import 'package:roam/core/services/storage_service.dart';
import 'package:roam/features/chat/data/repositories/chat_repository.dart';
import 'package:roam/features/check_in/data/repositories/check_in_repository.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';
import 'package:roam/features/discover/data/repositories/venue_repository.dart';
import 'package:roam/features/events/data/repositories/event_repository.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/onboarding/data/repositories/auth_repository.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/privacy/data/repositories/block_repository.dart';
import 'package:roam/features/profile/data/repositories/profile_repository.dart';
import 'package:roam/features/waves/data/repositories/wave_repository.dart';
import 'package:roam/firebase_options.dart';
import 'package:roam/injection.dart';

import 'mocks.dart';

// ── Mock storage ────────────────────────────────────────────────────────────

/// Mock for HydratedBloc storage.
class MockStorage extends Mock implements Storage {}

// ── Global mock instances ───────────────────────────────────────────────────

/// All mock instances — accessible from test files for stubbing.
late MockAuthRepository mockAuthRepo;
late MockVenueRepository mockVenueRepo;
late MockWaveRepository mockWaveRepo;
late MockCollabRepository mockCollabRepo;
late MockChatRepository mockChatRepo;
late MockCheckInRepository mockCheckInRepo;
late MockProfileRepository mockProfileRepo;
late MockBlockRepository mockBlockRepo;
late MockEventRepository mockEventRepo;
late MockLocationService mockLocationService;
late MockPermissionService mockPermissionService;
late MockStorageService mockStorageService;

/// Standard test user for integration tests.
late UserModel testUser;

// ── Setup ───────────────────────────────────────────────────────────────────

/// Initialize the integration test environment.
///
/// Call this once at the start of each test file's main().
/// Sets up Firebase, DI with mock overrides, and HydratedBloc storage.
Future<IntegrationTestWidgetsFlutterBinding> initTestEnvironment() async {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Mock HydratedBloc storage so cubits don't persist to disk.
  final mockStorage = MockStorage();
  when(() => mockStorage.read(any())).thenReturn(null);
  when(() => mockStorage.write(any(), any<dynamic>()))
      .thenAnswer((_) async {});
  when(() => mockStorage.delete(any())).thenAnswer((_) async {});
  when(() => mockStorage.clear()).thenAnswer((_) async {});
  HydratedBloc.storage = mockStorage;

  // Initialize real DI, then override with mocks.
  await configureDependencies();
  getIt.allowReassignment = true;

  _createMocks();
  _registerMocks();
  _buildTestUser();

  return binding;
}

void _createMocks() {
  mockAuthRepo = MockAuthRepository();
  mockVenueRepo = MockVenueRepository();
  mockWaveRepo = MockWaveRepository();
  mockCollabRepo = MockCollabRepository();
  mockChatRepo = MockChatRepository();
  mockCheckInRepo = MockCheckInRepository();
  mockProfileRepo = MockProfileRepository();
  mockBlockRepo = MockBlockRepository();
  mockEventRepo = MockEventRepository();
  mockLocationService = MockLocationService();
  mockPermissionService = MockPermissionService();
  mockStorageService = MockStorageService();
}

void _registerMocks() {
  getIt
    ..registerSingleton<AuthRepository>(mockAuthRepo)
    ..registerSingleton<VenueRepository>(mockVenueRepo)
    ..registerSingleton<WaveRepository>(mockWaveRepo)
    ..registerSingleton<CollabRepository>(mockCollabRepo)
    ..registerSingleton<ChatRepository>(mockChatRepo)
    ..registerSingleton<CheckInRepository>(mockCheckInRepo)
    ..registerSingleton<ProfileRepository>(mockProfileRepo)
    ..registerSingleton<BlockRepository>(mockBlockRepo)
    ..registerSingleton<EventRepository>(mockEventRepo)
    ..registerSingleton<LocationService>(mockLocationService)
    ..registerSingleton<PermissionService>(mockPermissionService)
    ..registerSingleton<StorageService>(mockStorageService);
}

void _buildTestUser() {
  final now = DateTime(2026, 1, 1);
  testUser = UserModel(
    uid: 'test-user-1',
    firstName: 'Tester',
    phoneNumber: '+15551234567',
    createdAt: now,
    updatedAt: now,
    vibes: const ['coffee', 'music'],
    isOnboarded: true,
  );
}

// ── Helpers ─────────────────────────────────────────────────────────────────

/// Pump the full RoamApp into the widget tester.
Future<void> pumpTestApp(WidgetTester tester) async {
  await tester.pumpWidget(const RoamApp());
  await tester.pumpAndSettle();
}

/// Set the AuthCubit to an authenticated state with a test user.
///
/// Also stubs getCurrentUser() to return the test user.
Future<void> seedAuthenticated({UserModel? user}) async {
  final effectiveUser = user ?? testUser;
  when(() => mockAuthRepo.getCurrentUser())
      .thenAnswer((_) async => effectiveUser);
  await getIt<AuthCubit>().checkAuthStatus();
}

/// Set the AuthCubit to unauthenticated state.
Future<void> seedUnauthenticated() async {
  when(() => mockAuthRepo.getCurrentUser()).thenAnswer((_) async => null);
  await getIt<AuthCubit>().checkAuthStatus();
}
