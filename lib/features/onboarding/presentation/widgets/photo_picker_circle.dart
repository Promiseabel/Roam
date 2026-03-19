import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/shared/theme/color_tokens.dart';

/// A circular photo picker with dashed border when empty,
/// solid tangerine border when photo is set.
///
/// On tap, shows a bottom sheet with "Take photo" and "Choose from library".
/// After selection, crops to a circle using image_cropper.
class PhotoPickerCircle extends StatelessWidget {
  const PhotoPickerCircle({
    required this.onPhotoSelected,
    this.photoFile,
    super.key,
  });

  final ValueChanged<File> onPhotoSelected;
  final File? photoFile;

  Future<void> _showPickerSheet(BuildContext context) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: ColorTokens.inkSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: ColorTokens.silver.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Gap(16),
              ListTile(
                leading: const Icon(
                  LucideIcons.camera,
                  color: ColorTokens.cloudWhite,
                ),
                title: const Text(
                  'Take photo',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
                onTap: () => Navigator.pop(context, ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(
                  LucideIcons.image,
                  color: ColorTokens.cloudWhite,
                ),
                title: const Text(
                  'Choose from library',
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: ColorTokens.cloudWhite,
                  ),
                ),
                onTap: () => Navigator.pop(context, ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );

    if (source == null) return;

    await _pickAndCrop(source);
  }

  Future<void> _pickAndCrop(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (picked == null) return;

      final cropped = await ImageCropper().cropImage(
        sourcePath: picked.path,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        compressQuality: 85,
        maxWidth: 512,
        maxHeight: 512,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Photo',
            toolbarColor: ColorTokens.ink,
            toolbarWidgetColor: ColorTokens.cloudWhite,
            backgroundColor: ColorTokens.ink,
            activeControlsWidgetColor: ColorTokens.tangerine,
            cropGridColor: ColorTokens.silver,
            cropFrameColor: ColorTokens.tangerine,
            cropStyle: CropStyle.circle,
          ),
          IOSUiSettings(
            title: 'Crop Photo',
            cropStyle: CropStyle.circle,
          ),
        ],
      );

      if (cropped != null) {
        onPhotoSelected(File(cropped.path));
      }
    } on Exception catch (e, st) {
      AppLogger.error(
        'Photo pick/crop failed',
        tag: 'PhotoPicker',
        error: e,
        stackTrace: st,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = photoFile != null;

    return GestureDetector(
      key: const ValueKey('photo_picker'),
      onTap: () => _showPickerSheet(context),
      child: SizedBox(
        width: 80,
        height: 80,
        child: hasPhoto
            ? _PhotoDisplay(file: photoFile!)
            : const _EmptyPlaceholder(),
      ),
    );
  }
}

class _PhotoDisplay extends StatelessWidget {
  const _PhotoDisplay({required this.file});

  final File file;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: ColorTokens.tangerine, width: 2),
      ),
      child: ClipOval(
        child: Image.file(
          file,
          width: 80,
          height: 80,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _EmptyPlaceholder extends StatelessWidget {
  const _EmptyPlaceholder();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedCirclePainter(
        color: ColorTokens.silver.withValues(alpha: 0.3),
        strokeWidth: 1.5,
        dashLength: 6,
        gapLength: 4,
      ),
      child: const Center(
        child: Icon(
          LucideIcons.camera,
          size: 24,
          color: ColorTokens.silver,
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  _DashedCirclePainter({
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.gapLength,
  });

  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final radius = (size.width - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    final circumference = 2 * 3.141592653589793 * radius;
    final dashCount = (circumference / (dashLength + gapLength)).floor();

    for (var i = 0; i < dashCount; i++) {
      final startAngle =
          (i * (dashLength + gapLength) / radius) - 3.141592653589793 / 2;
      final sweepAngle = dashLength / radius;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCirclePainter oldDelegate) =>
      color != oldDelegate.color ||
      strokeWidth != oldDelegate.strokeWidth ||
      dashLength != oldDelegate.dashLength ||
      gapLength != oldDelegate.gapLength;
}
