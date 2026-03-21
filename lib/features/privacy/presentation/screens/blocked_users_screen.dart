import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:roam/features/privacy/data/models/blocked_user_model.dart';
import 'package:roam/features/privacy/logic/blocked_users_cubit.dart';
import 'package:roam/features/privacy/logic/blocked_users_state.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/empty_state.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Blocked users list screen — view and unblock users.
class BlockedUsersScreen extends StatelessWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BlockedUsersCubit>(
      create: (_) => getIt<BlockedUsersCubit>()..start(),
      child: const _BlockedUsersView(),
    );
  }
}

class _BlockedUsersView extends StatelessWidget {
  const _BlockedUsersView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey('blocked_users_screen'),
      backgroundColor: ColorTokens.ink,
      appBar: AppBar(
        backgroundColor: ColorTokens.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'Blocked Users',
          style: TextStyle(
            fontFamily: 'Syne',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: ColorTokens.cloudWhite,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<BlockedUsersCubit, BlockedUsersState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (message) => ErrorSnackbar.show(context, message),
          );
        },
        builder: (context, state) {
          return state.when(
            initial: () => const _BlockedUsersSkeleton(),
            loading: () => const _BlockedUsersSkeleton(),
            error: (_) => const _BlockedUsersSkeleton(),
            loaded: (blockedUsers) {
              if (blockedUsers.isEmpty) {
                return const EmptyState(
                  icon: LucideIcons.shieldOff,
                  message: "You haven't blocked anyone",
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: blockedUsers.length,
                separatorBuilder: (_, __) => const Gap(8),
                itemBuilder: (context, index) {
                  final user = blockedUsers[index];
                  return _BlockedUserRow(
                    model: user,
                    onUnblock: () => _confirmUnblock(context, user),
                  )
                      .animate()
                      .fadeIn(
                        duration: 300.ms,
                        delay: Duration(milliseconds: index * 40),
                      )
                      .slideY(begin: 0.03);
                },
              );
            },
          );
        },
      ),
    );
  }

  void _confirmUnblock(BuildContext context, BlockedUserModel user) {
    final cubit = context.read<BlockedUsersCubit>();
    unawaited(showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: ColorTokens.ink3,
        title: const Text(
          'Unblock this person?',
          style: TextStyle(
            fontFamily: 'Syne',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: ColorTokens.cloudWhite,
          ),
        ),
        content: const Text(
          'They will be able to see you at venues and send you waves again.',
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 14,
            color: ColorTokens.silver,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.silver,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              unawaited(cubit.unblock(user.blockedUserId));
            },
            child: const Text(
              'Unblock',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.tangerine,
              ),
            ),
          ),
        ],
      ),
    ),);
  }
}

class _BlockedUserRow extends StatelessWidget {
  const _BlockedUserRow({
    required this.model,
    required this.onUnblock,
  });

  final BlockedUserModel model;
  final VoidCallback onUnblock;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: ColorTokens.inkSurface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Avatar
          if (model.blockedUserPhotoUrl != null)
            CachedNetworkImage(
              imageUrl: model.blockedUserPhotoUrl!,
              imageBuilder: (context, imageProvider) => CircleAvatar(
                radius: 20,
                backgroundColor: ColorTokens.ink3,
                backgroundImage: imageProvider,
              ),
              placeholder: (_, __) => const CircleAvatar(
                radius: 20,
                backgroundColor: ColorTokens.ink3,
                child: Icon(
                  LucideIcons.user,
                  size: 18,
                  color: ColorTokens.silver,
                ),
              ),
              errorWidget: (_, __, ___) => const CircleAvatar(
                radius: 20,
                backgroundColor: ColorTokens.ink3,
                child: Icon(
                  LucideIcons.user,
                  size: 18,
                  color: ColorTokens.silver,
                ),
              ),
            )
          else
            const CircleAvatar(
              radius: 20,
              backgroundColor: ColorTokens.ink3,
              child: Icon(
                LucideIcons.user,
                size: 18,
                color: ColorTokens.silver,
              ),
            ),
          const Gap(12),

          // Name
          Expanded(
            child: Text(
              model.blockedUserName ?? 'Unknown',
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.cloudWhite,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Gap(8),

          // Unblock button
          SizedBox(
            height: 36,
            child: OutlinedButton(
              onPressed: onUnblock,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(
                  color: ColorTokens.tangerine,
                  width: 1.5,
                ),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text(
                'Unblock',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorTokens.tangerine,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BlockedUsersSkeleton extends StatelessWidget {
  const _BlockedUsersSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        separatorBuilder: (_, __) => const Gap(8),
        itemBuilder: (_, __) => Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: ColorTokens.inkSurface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: ColorTokens.ink3,
              ),
              const Gap(12),
              Expanded(
                child: Container(
                  height: 14,
                  width: 100,
                  decoration: BoxDecoration(
                    color: ColorTokens.ink3,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const Gap(8),
              Container(
                height: 36,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: ColorTokens.ink3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
