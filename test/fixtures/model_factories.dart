import 'package:roam/features/chat/data/models/chat_session.dart';
import 'package:roam/features/chat/data/models/message_model.dart';
import 'package:roam/features/collabs/data/models/collab_model.dart';
import 'package:roam/features/discover/data/models/map_pin_data.dart';
import 'package:roam/features/discover/data/models/place_prediction.dart';
import 'package:roam/features/discover/data/models/venue_model.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/waves/data/models/wave_model.dart';

/// Factory helpers for creating test model instances.
class TestFixtures {
  TestFixtures._();

  static final _now = DateTime(2026, 3, 23);

  // ── Users ───────────────────────────────────────────────────────────────

  static UserModel user({
    String uid = 'user-1',
    String firstName = 'Alice',
    String phoneNumber = '+15551234567',
    List<String> vibes = const ['coffee', 'music'],
    bool isOnboarded = true,
    String? photoUrl,
    String? activeCheckInId,
  }) =>
      UserModel(
        uid: uid,
        firstName: firstName,
        phoneNumber: phoneNumber,
        createdAt: _now,
        updatedAt: _now,
        vibes: vibes,
        isOnboarded: isOnboarded,
        photoUrl: photoUrl,
        activeCheckInId: activeCheckInId,
      );

  // ── Venues ──────────────────────────────────────────────────────────────

  static VenueModel venue({
    String placeId = 'place-1',
    String name = 'Coffee Lab',
    String address = '123 Main St',
    double latitude = 37.7749,
    double longitude = -122.4194,
    int activeCheckInCount = 3,
  }) =>
      VenueModel(
        placeId: placeId,
        name: name,
        address: address,
        latitude: latitude,
        longitude: longitude,
        lastRefreshedAt: _now,
        createdAt: _now,
        updatedAt: _now,
        activeCheckInCount: activeCheckInCount,
      );

  static MapPinData mapPin({
    String placeId = 'place-1',
    String name = 'Coffee Lab',
    double latitude = 37.7749,
    double longitude = -122.4194,
    int checkInCount = 3,
  }) =>
      MapPinData(
        placeId: placeId,
        name: name,
        latitude: latitude,
        longitude: longitude,
        checkInCount: checkInCount,
      );

  static PlacePrediction prediction({
    String placeId = 'place-1',
    String description = 'Coffee Lab, 123 Main St',
  }) =>
      PlacePrediction(
        placeId: placeId,
        description: description,
      );

  // ── Waves ───────────────────────────────────────────────────────────────

  static WaveModel wave({
    String id = 'wave-1',
    String fromUserId = 'user-1',
    String toUserId = 'user-2',
    String venueId = 'place-1',
    String status = 'active',
    String fromUserName = 'Alice',
    String toUserName = 'Bob',
    String venueName = 'Coffee Lab',
    DateTime? mutualAt,
  }) =>
      WaveModel(
        id: id,
        fromUserId: fromUserId,
        toUserId: toUserId,
        venueId: venueId,
        status: status,
        fromUserName: fromUserName,
        toUserName: toUserName,
        venueName: venueName,
        createdAt: _now,
        expiresAt: _now.add(const Duration(hours: 4)),
        mutualAt: mutualAt,
      );

  // ── Collabs ─────────────────────────────────────────────────────────────

  static CollabModel collab({
    String id = 'collab-1',
    List<String> userIds = const ['user-1', 'user-2'],
    String proposerId = 'user-1',
    String waveId = 'wave-1',
    String where = 'Coffee Lab',
    String when = 'Tomorrow at 3pm',
    String format = 'coffee',
    String status = 'pending',
    String proposerName = 'Alice',
    String recipientName = 'Bob',
    String chatId = 'chat-1',
    String origin = 'planned',
    DateTime? expiresAt,
  }) =>
      CollabModel(
        id: id,
        userIds: userIds,
        proposerId: proposerId,
        waveId: waveId,
        where: where,
        when: when,
        format: format,
        status: status,
        proposerName: proposerName,
        recipientName: recipientName,
        chatId: chatId,
        createdAt: _now,
        updatedAt: _now,
        origin: origin,
        expiresAt: expiresAt,
      );

  // ── Messages ────────────────────────────────────────────────────────────

  static MessageModel message({
    String id = 'msg-1',
    String collabId = 'collab-1',
    String senderId = 'user-1',
    String text = 'Hello there!',
    String type = 'text',
    String senderName = 'Alice',
    DateTime? sentAt,
    DateTime? readAt,
  }) =>
      MessageModel(
        id: id,
        collabId: collabId,
        senderId: senderId,
        text: text,
        type: type,
        senderName: senderName,
        sentAt: sentAt ?? _now,
        readAt: readAt,
      );

  // ── Chat Sessions ──────────────────────────────────────────────────────

  static ChatSession chatSession({
    String collabId = 'collab-1',
    String partnerName = 'Bob',
    String collabStatus = 'confirmed',
    String collabWhere = 'Coffee Lab',
    String collabWhen = 'Tomorrow at 3pm',
    String? collabOrigin,
    DateTime? expiresAt,
  }) =>
      ChatSession(
        collabId: collabId,
        partnerName: partnerName,
        collabStatus: collabStatus,
        collabWhere: collabWhere,
        collabWhen: collabWhen,
        collabOrigin: collabOrigin,
        expiresAt: expiresAt,
      );
}
