import 'package:mocktail/mocktail.dart';
import 'package:roam/core/services/location_service.dart';
import 'package:roam/features/chat/data/repositories/chat_repository.dart';
import 'package:roam/features/collabs/data/repositories/collab_repository.dart';
import 'package:roam/features/discover/data/repositories/venue_repository.dart';
import 'package:roam/features/onboarding/data/repositories/auth_repository.dart';
import 'package:roam/features/waves/data/repositories/wave_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockVenueRepository extends Mock implements VenueRepository {}

class MockWaveRepository extends Mock implements WaveRepository {}

class MockCollabRepository extends Mock implements CollabRepository {}

class MockChatRepository extends Mock implements ChatRepository {}

class MockLocationService extends Mock implements LocationService {}
