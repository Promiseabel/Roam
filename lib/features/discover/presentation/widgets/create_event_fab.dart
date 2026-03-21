import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/features/events/presentation/sheets/event_create_sheet.dart';
import 'package:roam/features/onboarding/data/models/user_model.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Floating action button to create a new event on the Discover screen.
class CreateEventFab extends StatelessWidget {
  const CreateEventFab({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Create a new event',
      child: FloatingActionButton(
        key: const ValueKey('create_event_fab'),
        backgroundColor: ColorTokens.hotPink,
        onPressed: () {
          final authState = context.read<AuthCubit>().state;
          final user = authState.maybeWhen<UserModel?>(
            authenticated: (user) => user,
            orElse: () => null,
          );
          if (user == null) return;

          unawaited(HapticFeedback.lightImpact());
          unawaited(
            EventCreateSheet.show(context, currentUser: user),
          );
        },
        child: const Icon(
          LucideIcons.calendar,
          color: ColorTokens.cloudWhite,
        ),
      ),
    ).animate().fadeIn(delay: 200.ms).scale(
          begin: const Offset(0.8, 0.8),
          duration: 300.ms,
          curve: Curves.easeOut,
        );
  }
}
