import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mcp_toolkit/mcp_toolkit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:roam/app.dart';
import 'package:roam/config/env_config.dart';
import 'package:roam/core/enums/vibe_type.dart';
import 'package:roam/core/services/app_check_service.dart';
import 'package:roam/core/services/emulator_service.dart';
import 'package:roam/core/services/notification_service.dart';
import 'package:roam/core/services/remote_config_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/features/onboarding/logic/onboarding_cubit.dart';
import 'package:roam/injection.dart';

/// Whether MCP debug tools are enabled via --dart-define.
const _enableMcpTools = bool.fromEnvironment('ENABLE_MCP_TOOLS');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Register background message handler before Firebase init.
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Global error handling for Flutter framework errors.
  FlutterError.onError = (details) {
    AppLogger.error(
      'FlutterError: ${details.exceptionAsString()}',
      tag: 'FlutterError',
      error: details.exception,
      stackTrace: details.stack,
    );
  };

  // Global error handling for async / platform errors.
  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.error(
      'PlatformError: $error',
      tag: 'PlatformDispatcher',
      error: error,
      stackTrace: stack,
    );
    return true;
  };

  // Initialize Firebase with environment-specific options.
  await Firebase.initializeApp(options: EnvConfig.firebaseOptions);

  // Connect to emulators when USE_EMULATORS dart-define is true.
  await EmulatorService.connectIfEnabled();

  // Activate App Check (debug provider in dev/staging, production in prod).
  await AppCheckService.initialize();

  // Initialize HydratedBloc storage for persistent cubit state.
  final appDocDir = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(appDocDir.path),
  );

  // Initialize dependency injection.
  await configureDependencies();

  // Check auth status (reads persisted HydratedCubit state).
  unawaited(getIt<AuthCubit>().checkAuthStatus());

  // Initialize notification service (FCM token, listeners, permissions).
  unawaited(getIt<NotificationService>().initialize());

  // Fetch remote config (feature flags, Agora App ID, etc.).
  unawaited(getIt<RemoteConfigService>().initialize());

  // Initialize MCP toolkit in debug mode when enabled.
  if (kDebugMode && _enableMcpTools) {
    MCPToolkitBinding.instance
      ..initialize()
      ..initializeFlutterToolkit();
    _registerMcpTools();
  }

  AppLogger.info(
    'App initialized (env=${EnvConfig.label})',
    tag: 'Main',
  );

  runApp(const RoamApp());
}

/// Registers custom MCP debug tools for the Roam app.
void _registerMcpTools() {
  // Debug sign-in tool — bypasses phone auth for simulator testing.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final authCubit = getIt<AuthCubit>();
        unawaited(
          authCubit.debugSignIn().then((_) {
            final state = authCubit.state;
            debugPrint('[MCP] debugSignIn complete. State: $state');
            state.maybeWhen(
              authenticated: (user) {
                debugPrint('[MCP] Authenticated as ${user.uid}, '
                    'isOnboarded=${user.isOnboarded}');
                if (user.isOnboarded) {
                  router.go('/discover');
                } else {
                  router.go('/onboarding/profile');
                }
              },
              error: (msg) {
                debugPrint('[MCP] Auth error: $msg');
              },
              orElse: () {
                debugPrint('[MCP] Auth state unexpected: $state');
              },
            );
          }).catchError((Object e) {
            debugPrint('[MCP] debugSignIn exception: $e');
          }),
        );
        return MCPCallResult(
          message: 'Debug sign-in triggered.',
          parameters: {'triggered': true},
        );
      },
      definition: MCPToolDefinition(
        name: 'debug_sign_in',
        description: 'Sign in anonymously for simulator testing.',
        inputSchema: ObjectSchema(),
      ),
    ),
  );

  // Skip profile step — sets name + photo on OnboardingCubit directly.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final name = params['name']?.toString() ?? 'Roam Tester';
        try {
          // Copy test image to a temp path the app can read.
          final testFile = File('/tmp/test_avatar.png');
          if (!testFile.existsSync()) {
            return MCPCallResult(
              message: 'Test avatar not found at /tmp/test_avatar.png',
              parameters: {'error': 'file not found'},
            );
          }
          getIt<OnboardingCubit>()
            ..setName(name)
            ..setPhoto(testFile);
          debugPrint('[MCP] Set name=$name, photo=${testFile.path}');
          // Navigate to vibes screen.
          router.go('/onboarding/vibes');
          return MCPCallResult(
            message: 'Profile set: name=$name, navigating to vibes.',
            parameters: {'name': name, 'photo': testFile.path},
          );
        } on Exception catch (e) {
          return MCPCallResult(
            message: 'Failed: $e',
            parameters: {'error': '$e'},
          );
        }
      },
      definition: MCPToolDefinition(
        name: 'set_profile_and_continue',
        description: 'Set name+photo and skip to vibes screen.',
        inputSchema: ObjectSchema(
          properties: {
            'name': Schema.string(description: 'First name to set.'),
          },
        ),
      ),
    ),
  );

  // Navigation tool — uses the live GoRouter instance.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final dynamic rawRoute = params['route'] ?? '/';
        final route = rawRoute.toString();
        try {
          router.go(route);
          return MCPCallResult(
            message: 'Navigated to $route',
            parameters: {'route': route},
          );
        } on Exception catch (e) {
          return MCPCallResult(
            message: 'Navigation failed: $e',
            parameters: {'route': route, 'error': '$e'},
          );
        }
      },
      definition: MCPToolDefinition(
        name: 'navigate_to_route',
        description: 'Navigate to a GoRouter route path.',
        inputSchema: ObjectSchema(
          properties: {
            'route': Schema.string(
              description: 'The GoRouter path to navigate to.',
            ),
          },
          required: ['route'],
        ),
      ),
    ),
  );

  // List routes tool — returns actual registered route paths.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        return MCPCallResult(
          message: 'All registered GoRouter route paths.',
          parameters: {'routes': allRoutePaths},
        );
      },
      definition: MCPToolDefinition(
        name: 'list_routes',
        description: 'List all available GoRouter routes.',
        inputSchema: ObjectSchema(),
      ),
    ),
  );

  // Tap widget by ValueKey.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final key = params['key']?.toString() ?? '';
        if (key.isEmpty) {
          return MCPCallResult(
            message: 'Missing required "key" parameter.',
            parameters: {'error': 'key is required'},
          );
        }
        try {
          final element = _findElementByKey(key);
          if (element == null) {
            return MCPCallResult(
              message: 'Widget with key "$key" not found.',
              parameters: {'key': key, 'found': false},
            );
          }
          final renderObj = element.renderObject;
          if (renderObj is RenderBox) {
            final center = renderObj.localToGlobal(
              renderObj.size.center(Offset.zero),
            );
            // Simulate tap down + up.
            WidgetsBinding.instance.handlePointerEvent(PointerDownEvent(
              position: center,
            ),);
            Future.delayed(const Duration(milliseconds: 50), () {
              WidgetsBinding.instance.handlePointerEvent(PointerUpEvent(
                position: center,
              ),);
            });
            return MCPCallResult(
              message: 'Tapped widget "$key" at (${center.dx}, ${center.dy}).',
              parameters: {
                'key': key,
                'x': center.dx,
                'y': center.dy,
                'found': true,
              },
            );
          }
          return MCPCallResult(
            message: 'Widget "$key" found but has no RenderBox.',
            parameters: {'key': key, 'found': true, 'tapped': false},
          );
        } on Exception catch (e) {
          return MCPCallResult(
            message: 'Tap failed: $e',
            parameters: {'key': key, 'error': '$e'},
          );
        }
      },
      definition: MCPToolDefinition(
        name: 'tap_widget',
        description: 'Tap a widget by its ValueKey string.',
        inputSchema: ObjectSchema(
          properties: {
            'key': Schema.string(
              description: 'The ValueKey string of the widget to tap.',
            ),
          },
          required: ['key'],
        ),
      ),
    ),
  );

  // Tap at raw screen coordinates.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final x = (params['x'] as num?)?.toDouble() ?? 0;
        final y = (params['y'] as num?)?.toDouble() ?? 0;
        try {
          final binding = WidgetsBinding.instance;
          final position = Offset(x, y);
          binding.handlePointerEvent(PointerDownEvent(position: position));
          Future.delayed(const Duration(milliseconds: 50), () {
            binding.handlePointerEvent(PointerUpEvent(position: position));
          });
          return MCPCallResult(
            message: 'Tapped at ($x, $y).',
            parameters: {'x': x, 'y': y},
          );
        } on Exception catch (e) {
          return MCPCallResult(
            message: 'Tap failed: $e',
            parameters: {'x': x, 'y': y, 'error': '$e'},
          );
        }
      },
      definition: MCPToolDefinition(
        name: 'tap_coordinates',
        description: 'Tap at raw (x, y) screen coordinates.',
        inputSchema: ObjectSchema(
          properties: {
            'x': IntegerSchema(description: 'X coordinate.'),
            'y': IntegerSchema(description: 'Y coordinate.'),
          },
          required: ['x', 'y'],
        ),
      ),
    ),
  );

  // Enter text into focused input.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final text = params['text']?.toString() ?? '';
        try {
          ServicesBinding.instance.channelBuffers.push(
            SystemChannels.textInput.name,
            SystemChannels.textInput.codec.encodeMethodCall(
              MethodCall('TextInputClient.updateEditingState', <dynamic>[
                -1,
                <String, dynamic>{
                  'text': text,
                  'selectionBase': text.length,
                  'selectionExtent': text.length,
                  'composingBase': -1,
                  'composingExtent': -1,
                },
              ]),
            ),
            (_) {},
          );
          return MCPCallResult(
            message: 'Entered text: "$text".',
            parameters: {'text': text},
          );
        } on Exception catch (e) {
          return MCPCallResult(
            message: 'Enter text failed: $e',
            parameters: {'text': text, 'error': '$e'},
          );
        }
      },
      definition: MCPToolDefinition(
        name: 'enter_text',
        description: 'Type text into the currently focused input field.',
        inputSchema: ObjectSchema(
          properties: {
            'text': Schema.string(description: 'The text to enter.'),
          },
          required: ['text'],
        ),
      ),
    ),
  );

  // Select vibes and navigate to permissions screen.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        try {
          final onboardingCubit = getIt<OnboardingCubit>();
          // Parse vibes from params — handle various input formats.
          final vibeNames = <String>[];
          final dynamic rawVibes = params['vibes'];
          if (rawVibes is List) {
            vibeNames.addAll(rawVibes.map((e) => e.toString()));
          }
          if (vibeNames.isEmpty) {
            vibeNames.addAll(['coffee', 'music']);
          }
          final vibes = <VibeType>{};
          for (final name in vibeNames) {
            final match = VibeType.values
                .where((v) => v.name == name)
                .firstOrNull;
            if (match != null) {
              vibes.add(match);
            } else {
              debugPrint('[MCP] Unknown vibe: $name');
            }
          }
          if (vibes.length < 2) {
            return MCPCallResult(
              message: 'Need at least 2 valid vibes. Got: $vibeNames',
              parameters: {'error': 'insufficient vibes', 'parsed': vibes.length},
            );
          }
          onboardingCubit.setVibes(vibes);
          debugPrint('[MCP] Set vibes: $vibes');
          router.go('/onboarding/permissions');
          return MCPCallResult(
            message: 'Vibes set: ${vibes.map((v) => v.name).join(', ')}. '
                'Navigating to permissions.',
            parameters: {
              'vibes': vibes.map((v) => v.name).toList(),
              'count': vibes.length,
            },
          );
        } on Exception catch (e) {
          debugPrint('[MCP] select_vibes error: $e');
          return MCPCallResult(
            message: 'Failed: $e',
            parameters: {'error': '$e'},
          );
        }
      },
      definition: MCPToolDefinition(
        name: 'select_vibes_and_continue',
        description: 'Select vibes on OnboardingCubit and go to permissions.',
        inputSchema: ObjectSchema(
          properties: {
            'vibes': Schema.list(
              items: Schema.string(
                description: 'Vibe name (e.g. coffee, music, building).',
              ),
              description: 'List of vibe names to select.',
            ),
          },
        ),
      ),
    ),
  );

  // Complete onboarding — bypasses native permission dialogs for simulator.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        try {
          final onboardingCubit = getIt<OnboardingCubit>()
            ..debugSetLocationGranted();
          unawaited(
            onboardingCubit.completeOnboarding().then((_) {
              debugPrint('[MCP] completeOnboarding finished.');
              router.go('/discover');
            }).catchError((Object e) {
              debugPrint('[MCP] completeOnboarding error: $e');
            }),
          );
          return MCPCallResult(
            message: 'Completing onboarding (photo upload + Firestore update).',
            parameters: {'triggered': true},
          );
        } on Exception catch (e) {
          return MCPCallResult(
            message: 'Failed: $e',
            parameters: {'error': '$e'},
          );
        }
      },
      definition: MCPToolDefinition(
        name: 'complete_onboarding',
        description: 'Bypass permissions and complete the onboarding flow.',
        inputSchema: ObjectSchema(),
      ),
    ),
  );

  // Wait for widget — check if a widget with given ValueKey exists.
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final key = params['key']?.toString() ?? '';
        final found = _findElementByKey(key) != null;
        return MCPCallResult(
          message: found
              ? 'Widget "$key" is present.'
              : 'Widget "$key" not found.',
          parameters: {'key': key, 'found': found},
        );
      },
      definition: MCPToolDefinition(
        name: 'wait_for_widget',
        description: 'Check if a widget with the given ValueKey is present.',
        inputSchema: ObjectSchema(
          properties: {
            'key': Schema.string(
              description: 'The ValueKey string to look for.',
            ),
          },
          required: ['key'],
        ),
      ),
    ),
  );
}

/// Finds an [Element] in the widget tree by its [ValueKey] string.
Element? _findElementByKey(String keyString) {
  Element? found;
  void visitor(Element element) {
    if (found != null) return;
    final widget = element.widget;
    if (widget.key case ValueKey(value: final v)
        when v.toString() == keyString) {
      found = element;
      return;
    }
    element.visitChildren(visitor);
  }

  final context = rootNavigatorKey.currentContext;
  if (context is Element) {
    context.visitChildElements(visitor);
  }
  return found;
}
