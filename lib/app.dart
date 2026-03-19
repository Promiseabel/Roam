import 'package:flutter/material.dart';

/// Root widget for the Roam application.
class RoamApp extends StatelessWidget {
  const RoamApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(setup): Replace with MaterialApp.router + GoRouter + FlexColorScheme.
    return MaterialApp(
      title: 'Roam',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C3EFF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const _PlaceholderHome(),
    );
  }
}

class _PlaceholderHome extends StatelessWidget {
  const _PlaceholderHome();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Roam',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}
