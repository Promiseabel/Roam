import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// Gradient preset identifiers used as banner URLs.
///
/// These are stored in Firestore as the bannerUrl when a gradient preset
/// is selected (not a custom upload).
abstract final class BannerPresets {
  static const tangerineHotPink = 'gradient://tangerine-hotpink';
  static const jadeTangerine = 'gradient://jade-tangerine';
  static const hotPinkJade = 'gradient://hotpink-jade';
  static const ink3Tangerine = 'gradient://ink3-tangerine';
  static const jadeInk3 = 'gradient://jade-ink3';
  static const hotPinkInk3 = 'gradient://hotpink-ink3';

  static const List<String> all = [
    tangerineHotPink,
    jadeTangerine,
    hotPinkJade,
    ink3Tangerine,
    jadeInk3,
    hotPinkInk3,
  ];

  /// Returns the gradient for a preset identifier.
  static LinearGradient? gradientFor(String id) {
    return switch (id) {
      tangerineHotPink => const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ColorTokens.tangerine, ColorTokens.hotPink],
        ),
      jadeTangerine => const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ColorTokens.jade, ColorTokens.tangerine],
        ),
      hotPinkJade => const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ColorTokens.hotPink, ColorTokens.jade],
        ),
      ink3Tangerine => const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ColorTokens.ink3, ColorTokens.tangerine],
        ),
      jadeInk3 => const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ColorTokens.jade, ColorTokens.ink3],
        ),
      hotPinkInk3 => const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ColorTokens.hotPink, ColorTokens.ink3],
        ),
      _ => null,
    };
  }
}

/// A grid of gradient presets and an upload option for selecting a banner.
class BannerPickerGrid extends StatelessWidget {
  const BannerPickerGrid({
    required this.selectedBannerUrl,
    required this.onGradientSelected,
    required this.onUploadTapped,
    super.key,
  });

  final String? selectedBannerUrl;
  final ValueChanged<String> onGradientSelected;
  final ValueChanged<File> onUploadTapped;

  Future<void> _pickBannerImage() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1280,
        maxHeight: 720,
        imageQuality: 85,
      );

      if (picked == null) return;

      final file = File(picked.path);
      final fileSize = await file.length();

      // Max 10MB
      if (fileSize > 10 * 1024 * 1024) {
        AppLogger.warning(
          'Banner image too large: ${fileSize ~/ 1024}KB',
          tag: 'BannerPickerGrid',
        );
        return;
      }

      onUploadTapped(file);
    } on Exception catch (e, st) {
      AppLogger.error(
        'Banner image pick failed',
        tag: 'BannerPickerGrid',
        error: e,
        stackTrace: st,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 3 / 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        // 6 gradient presets
        for (var i = 0; i < BannerPresets.all.length; i++)
          _GradientOption(
            presetId: BannerPresets.all[i],
            gradient: BannerPresets.gradientFor(BannerPresets.all[i])!,
            isSelected: selectedBannerUrl == BannerPresets.all[i],
            index: i + 1,
            onTap: () => onGradientSelected(BannerPresets.all[i]),
          ),
        // Upload option
        _UploadOption(onTap: _pickBannerImage),
      ],
    );
  }
}

class _GradientOption extends StatelessWidget {
  const _GradientOption({
    required this.presetId,
    required this.gradient,
    required this.isSelected,
    required this.index,
    required this.onTap,
  });

  final String presetId;
  final LinearGradient gradient;
  final bool isSelected;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Banner option $index, ${isSelected ? 'selected' : 'not selected'}',
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: const BoxConstraints(minWidth: 80, minHeight: 60),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? Border.all(color: ColorTokens.tangerine, width: 2)
                : null,
          ),
          child: isSelected
              ? const Center(
                  child: Icon(
                    LucideIcons.check,
                    color: ColorTokens.cloudWhite,
                    size: 24,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}

class _UploadOption extends StatelessWidget {
  const _UploadOption({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Banner option 7, upload custom banner',
      child: GestureDetector(
        onTap: onTap,
        child: CustomPaint(
          painter: _DashedBorderPainter(
            color: ColorTokens.silver.withValues(alpha: 0.3),
            borderRadius: 12,
          ),
          child: Container(
            constraints: const BoxConstraints(minWidth: 80, minHeight: 60),
            decoration: BoxDecoration(
              color: ColorTokens.ink3,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  LucideIcons.image,
                  color: ColorTokens.silver,
                  size: 20,
                ),
                Gap(4),
                Text(
                  'Upload',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: ColorTokens.silver,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Paints a dashed border with rounded corners.
class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({
    required this.color,
    required this.borderRadius,
  });

  final Color color;
  final double borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(borderRadius),
    );

    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics();

    for (final metric in metrics) {
      var distance = 0.0;
      const dashLength = 6.0;
      const gapLength = 4.0;
      var draw = true;

      while (distance < metric.length) {
        final length = draw ? dashLength : gapLength;
        if (draw) {
          final extractPath = metric.extractPath(
            distance,
            (distance + length).clamp(0, metric.length),
          );
          canvas.drawPath(extractPath, paint);
        }
        distance += length;
        draw = !draw;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      color != oldDelegate.color || borderRadius != oldDelegate.borderRadius;
}
