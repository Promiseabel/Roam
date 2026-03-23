import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/services/auth_service.dart';
import 'package:roam/features/chat/data/models/message_model.dart';
import 'package:roam/features/chat/logic/chat_cubit.dart';
import 'package:roam/features/chat/logic/chat_state.dart';
import 'package:roam/features/chat/presentation/widgets/chat_input.dart';
import 'package:roam/features/chat/presentation/widgets/message_bubble.dart';
import 'package:roam/features/chat/presentation/widgets/plan_something_cta.dart';
import 'package:roam/features/chat/presentation/widgets/system_message_widget.dart';
import 'package:roam/features/chat/presentation/widgets/wind_down_banner.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/skeleton_layouts/chat_skeleton.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/user_avatar.dart';

/// Chat screen — messages for a Collab conversation.
///
/// Supports real-time messaging, read-only mode for inactive/completed collabs,
/// wind-down banners for spontaneous collabs nearing expiry, and system messages.
class ChatScreen extends StatelessWidget {
  const ChatScreen({required this.collabId, super.key});

  final String collabId;

  @override
  Widget build(BuildContext context) {
    final currentUserId = getIt<AuthService>().currentUser?.uid ?? '';

    return BlocProvider<ChatCubit>(
      create: (_) {
        final cubit = getIt<ChatCubit>();
        unawaited(cubit.start(
          collabId: collabId,
          currentUserId: currentUserId,
        ),);
        return cubit;
      },
      child: _ChatView(
        collabId: collabId,
        currentUserId: currentUserId,
      ),
    );
  }
}

class _ChatView extends StatelessWidget {
  const _ChatView({
    required this.collabId,
    required this.currentUserId,
  });

  final String collabId;
  final String currentUserId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('chat_screen'),
      backgroundColor: ColorTokens.ink,
      body: SafeArea(
        bottom: false,
        child: BlocConsumer<ChatCubit, ChatState>(
          listener: (context, state) {
            if (state is ChatError) {
              ErrorSnackbar.show(context, state.message);
            }
          },
          builder: (context, state) {
            return switch (state) {
              ChatInitial() || ChatLoading() => Column(
                  children: [
                    _buildAppBarPlaceholder(context),
                    const Expanded(child: ChatSkeleton()),
                  ],
                ),
              ChatLoaded() => _buildLoadedChat(context, state),
              ChatError() => Column(
                  children: [
                    _buildAppBarPlaceholder(context),
                    const Expanded(child: ChatSkeleton()),
                  ],
                ),
            };
          },
        ),
      ),
    );
  }

  Widget _buildAppBarPlaceholder(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              LucideIcons.arrowLeft,
              color: ColorTokens.cloudWhite,
            ),
            onPressed: () => context.pop(),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadedChat(BuildContext context, ChatLoaded state) {
    final session = state.chatSession;

    return Column(
      children: [
        // App bar
        _buildAppBar(context, state),

        // Wind-down banner
        if (state.isWindingDown)
          WindDownBanner(
            onPlanTap: () => _navigateToPlan(context),
          ),

        // Messages list
        Expanded(
          child: state.messages.isEmpty
              ? _buildEmptyState()
              : _buildMessageList(state),
        ),

        // Footer status text
        _buildFooterStatus(session.collabOrigin, state.isWindingDown, state.isReadOnly),

        // Input or read-only footer
        if (state.isReadOnly)
          _buildReadOnlyFooter(context)
        else
          ChatInput(
            onSend: (text) async {
              await context.read<ChatCubit>().sendMessage(
                    text: text,
                    senderId: currentUserId,
                    senderName: _getCurrentUserName(context),
                  );
            },
            isReadOnly: state.isReadOnly,
            isSending: state.isSending,
          ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context, ChatLoaded state) {
    final session = state.chatSession;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(
              LucideIcons.arrowLeft,
              color: ColorTokens.cloudWhite,
            ),
            onPressed: () => context.pop(),
          ),
          const Gap(4),
          UserAvatar(
            imageUrl: session.partnerPhotoUrl,
            radius: 16,
          ),
          const Gap(8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  session.partnerName,
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ColorTokens.cloudWhite,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _getSubtitle(session.collabOrigin, state.isReadOnly),
                  style: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                ),
              ],
            ),
          ),
          if (!state.isReadOnly)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => _navigateToPlan(context),
                child: Container(
                  height: 48,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: ColorTokens.tangerine, width: 1.5),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Text(
                    'Plan',
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: ColorTokens.tangerine,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMessageList(ChatLoaded state) {
    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: state.messages.length,
      itemBuilder: (context, index) {
        final message = state.messages[index];

        if (message.isSystem) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: SystemMessageWidget(
              message: message,
              onPlanTap: message.type == 'system_plan_nudge'
                  ? () => _navigateToPlan(context)
                  : null,
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: MessageBubble(
            message: message,
            isMine: message.senderId == currentUserId,
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            LucideIcons.messageCircle,
            size: 48,
            color: ColorTokens.silver,
          ),
          Gap(12),
          Text(
            'Start the conversation!',
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: ColorTokens.silver,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(
          begin: 0.1,
          duration: 300.ms,
          curve: Curves.easeOut,
        );
  }

  Widget _buildFooterStatus(
    String? collabOrigin,
    bool isWindingDown,
    bool isReadOnly,
  ) {
    final text = _getFooterText(collabOrigin, isWindingDown, isReadOnly);
    if (text == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontFamily: 'SpaceMono',
          fontSize: 11,
          fontWeight: FontWeight.w400,
          color: ColorTokens.silver,
        ),
      ),
    );
  }

  Widget _buildReadOnlyFooter(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          children: [
            const Text(
              'This connection is now read-only',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: ColorTokens.silver,
              ),
            ),
            const Gap(4),
            PlanSomethingCta(
              onTap: () => _navigateToPlan(context),
            ),
          ],
        ),
      ),
    );
  }

  String _getSubtitle(String? origin, bool isReadOnly) {
    if (isReadOnly) return 'Read-only';
    if (origin == 'spontaneous') return 'Mutual wave';
    return 'Planned collab';
  }

  String? _getFooterText(
    String? collabOrigin,
    bool isWindingDown,
    bool isReadOnly,
  ) {
    if (isReadOnly) return null; // Shown in read-only footer instead
    if (isWindingDown) return 'Connection winding down';
    if (collabOrigin == 'spontaneous') return 'Chat opened by mutual wave';
    return 'Chat unlocked by Collab \u00b7 stays open';
  }

  String _getCurrentUserName(BuildContext context) {
    // The auth service provides the current user's display name
    // For now, use a fallback since UserModel is on AuthCubit
    return 'You';
  }

  void _navigateToPlan(BuildContext context) {
    unawaited(context.push('/collabs/plan/$collabId'));
  }
}
