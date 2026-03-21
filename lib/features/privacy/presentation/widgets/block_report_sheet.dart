import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/features/privacy/data/repositories/block_repository.dart';
import 'package:roam/injection.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';

/// Report categories for user reports.
enum ReportCategory {
  inappropriateBehavior('Inappropriate behavior'),
  harassment('Harassment'),
  spamFake('Spam or fake account'),
  other('Other');

  const ReportCategory(this.label);
  final String label;

  String get value => switch (this) {
        ReportCategory.inappropriateBehavior => 'inappropriate_behavior',
        ReportCategory.harassment => 'harassment',
        ReportCategory.spamFake => 'spam_fake',
        ReportCategory.other => 'other',
      };
}

/// Bottom sheet for blocking and reporting a user.
///
/// Call [BlockReportSheet.show] to display it.
class BlockReportSheet extends StatefulWidget {
  const BlockReportSheet._({
    required this.userId,
    required this.userName,
    this.userPhotoUrl,
  });

  final String userId;
  final String userName;
  final String? userPhotoUrl;

  /// Shows the block/report bottom sheet.
  static Future<void> show(
    BuildContext context, {
    required String userId,
    required String userName,
    String? userPhotoUrl,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: ColorTokens.inkSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      isScrollControlled: true,
      builder: (_) => BlockReportSheet._(
        userId: userId,
        userName: userName,
        userPhotoUrl: userPhotoUrl,
      ),
    );
  }

  @override
  State<BlockReportSheet> createState() => _BlockReportSheetState();
}

class _BlockReportSheetState extends State<BlockReportSheet> {
  ReportCategory? _selectedCategory;
  final _descriptionController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submitReport() async {
    if (_selectedCategory == null || _isSubmitting) return;

    setState(() => _isSubmitting = true);

    try {
      await HapticFeedback.lightImpact();
      final repo = getIt<BlockRepository>();
      await repo.reportUser(
        reportedUserId: widget.userId,
        category: _selectedCategory!.value,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        reportedUserName: widget.userName,
        reportedUserPhotoUrl: widget.userPhotoUrl,
      );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: ColorTokens.jade,
            content: Text(
              'Report submitted. ${widget.userName} has been blocked.',
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        );
      }
    } on Exception catch (e) {
      if (mounted) {
        ErrorSnackbar.show(context, 'Failed to submit report: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _blockUser() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: ColorTokens.ink3,
        title: Text(
          'Block ${widget.userName}?',
          style: const TextStyle(
            fontFamily: 'Syne',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: ColorTokens.cloudWhite,
          ),
        ),
        content: const Text(
          "They won't be able to see you at venues or send you waves.",
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 14,
            color: ColorTokens.silver,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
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
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(
              'Block',
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorTokens.hotPink,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isSubmitting = true);

    try {
      await HapticFeedback.lightImpact();
      final repo = getIt<BlockRepository>();
      await repo.blockUser(
        blockedUserId: widget.userId,
        blockedUserName: widget.userName,
        blockedUserPhotoUrl: widget.userPhotoUrl,
      );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: ColorTokens.jade,
            content: Text(
              '${widget.userName} has been blocked.',
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        );
      }
    } on Exception catch (e) {
      if (mounted) {
        ErrorSnackbar.show(context, 'Failed to block user: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.85,
      expand: false,
      builder: (context, scrollController) {
        return SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: ColorTokens.silver,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const Gap(24),

              // ── Report section ─────────────────────────────
              const Text(
                'REPORT',
                style: TextStyle(
                  fontFamily: 'SpaceMono',
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1,
                  color: ColorTokens.silver,
                ),
              ),
              const Gap(12),

              // Radio options
              for (final category in ReportCategory.values)
                _RadioTile(
                  label: category.label,
                  selected: _selectedCategory == category,
                  onTap: () => setState(() => _selectedCategory = category),
                ),

              const Gap(12),

              // Description field
              TextField(
                controller: _descriptionController,
                maxLength: 500,
                maxLines: 3,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  color: ColorTokens.cloudWhite,
                ),
                decoration: InputDecoration(
                  hintText: 'Additional details (optional)',
                  hintStyle: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 14,
                    color: ColorTokens.silver.withValues(alpha: 0.6),
                  ),
                  filled: true,
                  fillColor: ColorTokens.ink3,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  counterStyle: const TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 11,
                    color: ColorTokens.silver,
                  ),
                ),
              ),
              const Gap(12),

              // Submit report button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed:
                      _selectedCategory != null && !_isSubmitting
                          ? _submitReport
                          : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorTokens.tangerine,
                    disabledBackgroundColor:
                        ColorTokens.tangerine.withValues(alpha: 0.3),
                    shape: const StadiumBorder(),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Submit Report',
                          style: TextStyle(
                            fontFamily: 'DMSans',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),

              const Gap(32),

              // ── Block section ──────────────────────────────
              const Text(
                'BLOCK',
                style: TextStyle(
                  fontFamily: 'SpaceMono',
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1,
                  color: ColorTokens.silver,
                ),
              ),
              const Gap(12),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: _isSubmitting ? null : _blockUser,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: ColorTokens.hotPink,
                      width: 1.5,
                    ),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    'Block ${widget.userName}',
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ColorTokens.hotPink,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RadioTile extends StatelessWidget {
  const _RadioTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Icon(
                selected ? LucideIcons.circleDot : LucideIcons.circle,
                size: 20,
                color: selected ? ColorTokens.tangerine : ColorTokens.silver,
              ),
              const Gap(12),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: selected
                      ? ColorTokens.cloudWhite
                      : ColorTokens.silver,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
