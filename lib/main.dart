import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mcp_toolkit/mcp_toolkit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:roam/app.dart';
import 'package:roam/core/services/emulator_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/firebase_options.dart';
import 'package:roam/injection.dart';

/// Whether MCP debug tools are enabled via --dart-define.
const _enableMcpTools = bool.fromEnvironment('ENABLE_MCP_TOOLS');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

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

  // Initialize Firebase.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Connect to emulators when USE_EMULATORS dart-define is true.
  await EmulatorService.connectIfEnabled();

  // Initialize HydratedBloc storage for persistent cubit state.
  final appDocDir = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(appDocDir.path),
  );

  // Initialize dependency injection.
  await configureDependencies();

  // Initialize MCP toolkit in debug mode when enabled.
  if (kDebugMode && _enableMcpTools) {
    MCPToolkitBinding.instance
      ..initialize()
      ..initializeFlutterToolkit();
    _registerMcpTools();
  }

  AppLogger.info('App initialized successfully', tag: 'Main');

  runApp(const RoamApp());
}

/// Registers custom MCP debug tools for the Roam app.
void _registerMcpTools() {
  // Navigation tool
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        final route = params['route'] ?? '/';
        // TODO(mcp): Implement GoRouter navigation once router is set up.
        return MCPCallResult(
          message: 'Navigation to $route — GoRouter not yet configured.',
          parameters: {'route': route},
        );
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

  // List routes tool
  addMcpTool(
    MCPCallEntry.tool(
      handler: (params) {
        return MCPCallResult(
          message: 'Available routes (GoRouter not yet configured).',
          parameters: {
            'routes': [
              '/auth',
              '/onboarding',
              '/discover',
              '/waves',
              '/collabs',
              '/profile',
            ],
          },
        );
      },
      definition: MCPToolDefinition(
        name: 'list_routes',
        description: 'List all available GoRouter routes.',
        inputSchema: ObjectSchema(),
      ),
    ),
  );
}
