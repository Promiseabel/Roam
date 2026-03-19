import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mcp_toolkit/mcp_toolkit.dart';
import 'package:roam/app.dart';

/// Whether MCP debug tools are enabled via --dart-define.
const _enableMcpTools = bool.fromEnvironment('ENABLE_MCP_TOOLS');

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize MCP toolkit in debug mode when enabled.
  if (kDebugMode && _enableMcpTools) {
    MCPToolkitBinding.instance
      ..initialize()
      ..initializeFlutterToolkit();
    _registerMcpTools();
  }

  // TODO(setup): Initialize Firebase, HydratedBloc storage, and DI.
  // await Firebase.initializeApp();
  // HydratedBloc.storage = await HydratedStorage.build(
  //   storageDirectory: await getApplicationDocumentsDirectory(),
  // );
  // await configureDependencies();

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
