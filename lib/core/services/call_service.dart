import 'dart:async';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Manages Agora RTC engine for voice/video calls within collabs.
///
/// Handles token generation via Cloud Function, engine lifecycle,
/// and audio/video controls. Registered as a lazy singleton so
/// only one call can be active at a time.
@lazySingleton
class CallService {
  static const String _tag = 'CallService';

  RtcEngine? _engine;
  RtcEngineEventHandler? _eventHandler;
  bool _isInCall = false;
  bool _isMuted = false;
  bool _isSpeakerOn = true;
  bool _isCameraOn = false;
  String? _currentCollabId;

  bool get isInCall => _isInCall;
  bool get isMuted => _isMuted;
  bool get isSpeakerOn => _isSpeakerOn;
  bool get isCameraOn => _isCameraOn;
  String? get currentCollabId => _currentCollabId;

  final _remoteUserJoinedController = StreamController<int>.broadcast();
  final _remoteUserLeftController = StreamController<int>.broadcast();
  final _connectionStateController =
      StreamController<ConnectionStateType>.broadcast();

  Stream<int> get onRemoteUserJoined => _remoteUserJoinedController.stream;
  Stream<int> get onRemoteUserLeft => _remoteUserLeftController.stream;
  Stream<ConnectionStateType> get onConnectionStateChanged =>
      _connectionStateController.stream;

  /// Starts a call for the given collab.
  ///
  /// Fetches an Agora token from Cloud Functions, initializes the
  /// RTC engine, and joins the channel.
  Future<void> startCall({
    required String collabId,
    required bool isVideo,
  }) async {
    if (_isInCall) {
      throw StateError('Already in a call. End the current call first.');
    }

    AppLogger.info(
      'Starting ${isVideo ? 'video' : 'voice'} call for collab $collabId',
      tag: _tag,
    );

    // Generate token via Cloud Function
    final callable =
        FirebaseFunctions.instance.httpsCallable('generateAgoraToken');
    final result = await callable.call<Map<String, dynamic>>(
      {'collabId': collabId},
    );

    final data = result.data;
    final token = data['token'] as String;
    final channelName = data['channelName'] as String;
    final appId = data['appId'] as String;

    // Initialize engine
    _engine = createAgoraRtcEngine();
    await _engine!.initialize(
      RtcEngineContext(
        appId: appId,
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ),
    );

    // Register event handlers
    _eventHandler = RtcEngineEventHandler(
      onUserJoined: (connection, remoteUid, elapsed) {
        AppLogger.info('Remote user joined: $remoteUid', tag: _tag);
        _remoteUserJoinedController.add(remoteUid);
      },
      onUserOffline: (connection, remoteUid, reason) {
        AppLogger.info('Remote user left: $remoteUid', tag: _tag);
        _remoteUserLeftController.add(remoteUid);
      },
      onConnectionStateChanged: (connection, state, reason) {
        AppLogger.info(
          'Connection state: $state, reason: $reason',
          tag: _tag,
        );
        _connectionStateController.add(state);
      },
      onError: (err, msg) {
        AppLogger.error('Agora error: $err - $msg', tag: _tag);
      },
    );
    _engine!.registerEventHandler(_eventHandler!);

    // Enable audio/video
    await _engine!.enableAudio();
    if (isVideo) {
      await _engine!.enableVideo();
      _isCameraOn = true;
    }

    // Set speaker on by default
    await _engine!.setEnableSpeakerphone(true);
    _isSpeakerOn = true;

    // Join channel
    await _engine!.joinChannel(
      token: token,
      channelId: channelName,
      uid: 0,
      options: const ChannelMediaOptions(
        autoSubscribeAudio: true,
        autoSubscribeVideo: true,
        publishMicrophoneTrack: true,
        publishCameraTrack: true,
      ),
    );

    _currentCollabId = collabId;
    _isInCall = true;
    _isMuted = false;

    AppLogger.info('Joined channel: $channelName', tag: _tag);
  }

  /// Ends the current call, leaving the channel and releasing the engine.
  Future<void> endCall() async {
    if (!_isInCall || _engine == null) return;

    AppLogger.info('Ending call for collab $_currentCollabId', tag: _tag);

    await _engine!.leaveChannel();
    if (_eventHandler != null) {
      _engine!.unregisterEventHandler(_eventHandler!);
      _eventHandler = null;
    }
    await _engine!.release();
    _engine = null;

    _isInCall = false;
    _isMuted = false;
    _isSpeakerOn = true;
    _isCameraOn = false;
    _currentCollabId = null;
  }

  /// Toggles local audio mute. Returns the new muted state.
  Future<bool> toggleMute() async {
    if (_engine == null) return _isMuted;
    _isMuted = !_isMuted;
    await _engine!.muteLocalAudioStream(_isMuted);
    return _isMuted;
  }

  /// Toggles speakerphone. Returns the new speaker state.
  Future<bool> toggleSpeaker() async {
    if (_engine == null) return _isSpeakerOn;
    _isSpeakerOn = !_isSpeakerOn;
    await _engine!.setEnableSpeakerphone(_isSpeakerOn);
    return _isSpeakerOn;
  }

  /// Toggles local video. Returns the new camera state.
  Future<bool> toggleCamera() async {
    if (_engine == null) return _isCameraOn;
    _isCameraOn = !_isCameraOn;
    await _engine!.muteLocalVideoStream(!_isCameraOn);
    return _isCameraOn;
  }

  /// Returns the current RTC engine for rendering video views.
  RtcEngine? get engine => _engine;

  /// Disposes all stream controllers.
  @disposeMethod
  Future<void> dispose() async {
    await _remoteUserJoinedController.close();
    await _remoteUserLeftController.close();
    await _connectionStateController.close();
  }
}
