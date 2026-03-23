import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/events/data/models/event_create_params.dart';
import 'package:roam/features/events/data/models/event_model.dart';
import 'package:roam/features/events/data/repositories/event_repository.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';

/// Firestore-backed implementation of [EventRepository].
@LazySingleton(as: EventRepository)
class EventRepositoryImpl implements EventRepository {
  EventRepositoryImpl(this._firebaseService);

  final FirebaseService _firebaseService;
  static const String _tag = 'EventRepository';

  CollectionReference<Map<String, dynamic>> get _eventsRef =>
      _firebaseService.firestore
          .collection(FirebaseConstants.eventsCollection);

  @override
  Future<EventModel> createEvent(
    EventCreateParams params,
    UserModel currentUser,
  ) async {
    try {
      // 1. Check one active event per user
      final activeEventsQuery = await _eventsRef
          .where('creatorId', isEqualTo: currentUser.uid)
          .where('status', isEqualTo: 'active')
          .where('deletedAt', isNull: true)
          .limit(1)
          .get();

      if (activeEventsQuery.docs.isNotEmpty) {
        throw const AppException.validation(
          message: 'You already have an active event. '
              'End it before creating a new one.',
        );
      }

      // 2. Calculate start and expiry times
      final now = DateTime.now();
      final expiresAt = now.add(Duration(minutes: params.durationMinutes));

      // 3. Create event document
      final newDocRef = _eventsRef.doc();

      final newEvent = EventModel(
        id: newDocRef.id,
        creatorId: currentUser.uid,
        venueId: params.venueId,
        name: params.name,
        description: params.description,
        vibe: params.vibe,
        radius: params.radius,
        visibility: params.visibility,
        status: 'active',
        attendeeCount: 1,
        attendeeIds: [currentUser.uid],
        creatorName: currentUser.firstName,
        creatorPhotoUrl: currentUser.photoUrl,
        venueName: params.venueName,
        startsAt: now,
        expiresAt: expiresAt,
        createdAt: now,
      );

      await newDocRef.set(newEvent.toCreateMap());

      AppLogger.info(
        'Event created: ${newDocRef.id} by ${currentUser.uid}',
        tag: _tag,
      );

      return newEvent;
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('createEvent failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to create event: $e');
    }
  }

  @override
  Future<void> joinEvent(String eventId, String userId) async {
    try {
      final doc = await _eventsRef.doc(eventId).get();
      if (!doc.exists) {
        throw const AppException.notFound(message: 'Event not found.');
      }

      final event = EventModelFirestore.fromFirestore(doc);

      if (event.isFull) {
        throw const AppException.validation(
          message: 'This event is full (max 50 attendees).',
        );
      }

      if (event.attendeeIds.contains(userId)) {
        throw const AppException.validation(
          message: 'You have already joined this event.',
        );
      }

      await _eventsRef.doc(eventId).update({
        'attendeeIds': FieldValue.arrayUnion([userId]),
        'attendeeCount': FieldValue.increment(1),
      });

      AppLogger.info(
        'User $userId joined event $eventId',
        tag: _tag,
      );
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('joinEvent failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to join event: $e');
    }
  }

  @override
  Future<void> leaveEvent(String eventId, String userId) async {
    try {
      await _eventsRef.doc(eventId).update({
        'attendeeIds': FieldValue.arrayRemove([userId]),
        'attendeeCount': FieldValue.increment(-1),
      });

      AppLogger.info(
        'User $userId left event $eventId',
        tag: _tag,
      );
    } on Exception catch (e) {
      AppLogger.error('leaveEvent failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to leave event: $e');
    }
  }

  @override
  Stream<List<EventModel>> getActiveEvents() {
    return _eventsRef
        .where('status', isEqualTo: 'active')
        .where('deletedAt', isNull: true)
        .orderBy('createdAt', descending: true)
        .limit(100)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(EventModelFirestore.fromFirestore)
              .toList(),
        );
  }

  @override
  Stream<List<EventModel>> getEventsAtVenue(String venueId) {
    return _eventsRef
        .where('venueId', isEqualTo: venueId)
        .where('status', isEqualTo: 'active')
        .where('deletedAt', isNull: true)
        .limit(50)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(EventModelFirestore.fromFirestore)
              .toList(),
        );
  }

  @override
  Future<EventModel> getEventById(String eventId) async {
    try {
      final doc = await _eventsRef.doc(eventId).get();
      if (!doc.exists) {
        throw const AppException.notFound(message: 'Event not found.');
      }
      return EventModelFirestore.fromFirestore(doc);
    } on AppException {
      rethrow;
    } on Exception catch (e) {
      AppLogger.error('getEventById failed: $e', tag: _tag, error: e);
      throw AppException.server(message: 'Failed to load event: $e');
    }
  }

  @override
  Future<List<EventModel>> getEventsByCreator(String userId) async {
    try {
      final query = await _eventsRef
          .where('creatorId', isEqualTo: userId)
          .where('deletedAt', isNull: true)
          .orderBy('createdAt', descending: true)
          .get();

      return query.docs
          .map(EventModelFirestore.fromFirestore)
          .toList();
    } on Exception catch (e) {
      AppLogger.error('getEventsByCreator failed: $e', tag: _tag, error: e);
      throw AppException.server(
        message: 'Failed to load your events: $e',
      );
    }
  }
}
