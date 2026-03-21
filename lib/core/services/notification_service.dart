import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/app.dart';
import 'package:roam/core/services/auth_service.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/notifications/logic/notification_settings_cubit.dart';
import 'package:roam/features/notifications/logic/notification_settings_state.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/widgets/notification_banner.dart';

/// Top-level background message handler.
///
/// Must be a top-level function (not inside a class) for Firebase.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Background handler just logs — navigation happens via onMessageOpenedApp.
  AppLogger.info(
    'Background message received: ${message.messageId}',
    tag: 'FCM',
  );
}

/// Manages FCM token lifecycle, foreground notifications, and deep linking.
@lazySingleton
class NotificationService {
  NotificationService(this._firebaseService, this._authService);

  final FirebaseService _firebaseService;
  final AuthService _authService;

  static const String _tag = 'NotificationService';

  StreamSubscription<String>? _tokenRefreshSub;
  StreamSubscription<RemoteMessage>? _foregroundSub;

  /// Initializes FCM: requests permission, saves token, sets up listeners.
  Future<void> initialize() async {
    try {
      // 1. Request permission (iOS).
      final settings =
          await _firebaseService.messaging.requestPermission();
      AppLogger.info(
        'Notification permission: ${settings.authorizationStatus}',
        tag: _tag,
      );

      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        AppLogger.warning('Notification permission denied', tag: _tag);
        return;
      }

      // 2. Get and save FCM token.
      final token = await _firebaseService.messaging.getToken();
      if (token != null) {
        await _saveToken(token);
      }

      // 3. Listen for token refresh.
      _tokenRefreshSub =
          _firebaseService.messaging.onTokenRefresh.listen(_saveToken);

      // 4. Foreground message listener.
      _foregroundSub = FirebaseMessaging.onMessage
          .listen(_handleForegroundMessage);

      // 5. Handle notification tap — app was terminated.
      final initialMessage =
          await _firebaseService.messaging.getInitialMessage();
      if (initialMessage != null) {
        _handleNotificationTap(initialMessage);
      }

      // 6. Handle notification tap — app was in background.
      FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);

      AppLogger.info('NotificationService initialized', tag: _tag);
    } on Exception catch (e, s) {
      AppLogger.error(
        'NotificationService initialization failed: $e',
        tag: _tag,
        error: e,
        stackTrace: s,
      );
    }
  }

  /// Saves the FCM token to the current user's Firestore document.
  Future<void> _saveToken(String token) async {
    final uid = _authService.currentUser?.uid;
    if (uid == null) {
      AppLogger.warning('Cannot save FCM token — no user signed in', tag: _tag);
      return;
    }

    try {
      await _firebaseService.firestore
          .collection('users')
          .doc(uid)
          .update({'fcmToken': token});
      AppLogger.info('FCM token saved for user $uid', tag: _tag);
    } on Exception catch (e) {
      AppLogger.error(
        'Failed to save FCM token: $e',
        tag: _tag,
        error: e,
      );
    }
  }

  /// Handles foreground messages — shows in-app banner if settings allow.
  void _handleForegroundMessage(RemoteMessage message) {
    AppLogger.info(
      'Foreground message: ${message.messageId} type=${message.data['type']}',
      tag: _tag,
    );

    // Check notification settings.
    if (!_isNotificationEnabled(message.data['type'] as String?)) {
      AppLogger.debug('Notification suppressed by settings', tag: _tag);
      return;
    }

    final notification = message.notification;
    if (notification == null) return;

    // Check if user is already on the target screen.
    final targetRoute = _mapToRoute(message.data);
    final currentLocation = router.routeInformationProvider.value.uri.path;
    if (targetRoute != null && currentLocation == targetRoute) {
      AppLogger.debug(
        'Suppressing banner — already on target screen: $targetRoute',
        tag: _tag,
      );
      return;
    }

    // Show in-app banner.
    final context = rootNavigatorKey.currentContext;
    if (context != null) {
      NotificationBanner.show(
        context,
        title: notification.title ?? '',
        body: notification.body ?? '',
        onTap: () {
          if (targetRoute != null) {
            router.go(targetRoute);
          }
        },
      );
    }
  }

  /// Handles notification tap — navigates to the appropriate screen.
  void _handleNotificationTap(RemoteMessage message) {
    AppLogger.info(
      'Notification tapped: type=${message.data['type']}',
      tag: _tag,
    );

    final route = _mapToRoute(message.data);
    if (route != null) {
      router.go(route);
    }
  }

  /// Maps notification data payload to a GoRouter deep link route.
  String? _mapToRoute(Map<String, dynamic> data) {
    final type = data['type'] as String?;
    final collabId = data['collabId'] as String?;
    final eventId = data['eventId'] as String?;

    return switch (type) {
      'wave_received' => '/waves',
      'wave_mutual' => '/waves',
      'collab_proposed' => '/collabs',
      'collab_confirmed' when collabId != null => '/collabs/$collabId/chat',
      'collab_reminder' when collabId != null =>
        '/collabs/incoming/$collabId',
      'message_received' when collabId != null => '/collabs/$collabId/chat',
      'event_nearby' when eventId != null => '/discover/event/$eventId',
      'event_starting_soon' when eventId != null =>
        '/discover/event/$eventId',
      _ => null,
    };
  }

  /// Checks if notifications are enabled for a given type.
  bool _isNotificationEnabled(String? type) {
    try {
      final cubit = getIt<NotificationSettingsCubit>();
      final settings = cubit.state.maybeWhen(
        loaded: (s) => s,
        orElse: () => null,
      );

      if (settings == null) return true; // Default to showing if no settings.
      if (!settings.masterToggle) return false;

      return switch (type) {
        'wave_received' => settings.waveReceived,
        'wave_mutual' => settings.waveMutual,
        'collab_proposed' => settings.collabProposed,
        'collab_confirmed' => settings.collabConfirmed,
        'collab_reminder' => settings.collabReminder,
        'message_received' => settings.messageReceived,
        'event_nearby' => settings.eventStartingSoon,
        'event_starting_soon' => settings.eventStartingSoon,
        _ => true,
      };
    } on Exception {
      return true; // Default to showing if settings unavailable.
    }
  }

  /// Cleans up listeners.
  Future<void> dispose() async {
    await _tokenRefreshSub?.cancel();
    await _foregroundSub?.cancel();
  }
}
