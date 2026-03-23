import 'package:mocktail/mocktail.dart';
import 'package:roam/core/services/location_service.dart';
import 'package:roam/core/services/permission_service.dart';
import 'package:roam/core/services/storage_service.dart';
import 'package:roam/features/chat/data/repositories/chat_repository.dart';
import 'package:roam/features/check_in/data/repositories/check_in_repository.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';
import 'package:roam/features/discover/data/repositories/venue_repository.dart';
import 'package:roam/features/events/data/repositories/event_repository.dart';
import 'package:roam/features/onboarding/data/repositories/auth_repository.dart';
import 'package:roam/features/privacy/data/repositories/block_repository.dart';
import 'package:roam/features/profile/data/repositories/profile_repository.dart';
import 'package:roam/features/waves/data/repositories/wave_repository.dart';

// ── Repository mocks ────────────────────────────────────────────────────────

class MockAuthRepository extends Mock implements AuthRepository {}

class MockVenueRepository extends Mock implements VenueRepository {}

class MockWaveRepository extends Mock implements WaveRepository {}

class MockCollabRepository extends Mock implements CollabRepository {}

class MockChatRepository extends Mock implements ChatRepository {}

class MockCheckInRepository extends Mock implements CheckInRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockBlockRepository extends Mock implements BlockRepository {}

class MockEventRepository extends Mock implements EventRepository {}

// ── Service mocks ───────────────────────────────────────────────────────────

class MockLocationService extends Mock implements LocationService {}

class MockPermissionService extends Mock implements PermissionService {}

class MockStorageService extends Mock implements StorageService {}
