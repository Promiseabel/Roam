import 'package:roam/features/events/data/models/event_create_params.dart';
import 'package:roam/features/events/data/models/event_model.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Abstract interface for event operations.
abstract class EventRepository {
  /// Create a new event. Enforces one active event per user.
  Future<EventModel> createEvent(
    EventCreateParams params,
    UserModel currentUser,
  );

  /// Join an existing event. Enforces max 50 attendees.
  Future<void> joinEvent(String eventId, String userId);

  /// Leave an event the user has joined.
  Future<void> leaveEvent(String eventId, String userId);

  /// Real-time stream of all active events.
  Stream<List<EventModel>> getActiveEvents();

  /// Real-time stream of active events at a specific venue.
  Stream<List<EventModel>> getEventsAtVenue(String venueId);

  /// Fetch a single event by ID.
  Future<EventModel> getEventById(String eventId);

  /// Fetch all events created by a user.
  Future<List<EventModel>> getEventsByCreator(String userId);
}
