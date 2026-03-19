import 'package:flutter/material.dart';

import 'package:roam/shared/theme/color_tokens.dart';

/// Utility for showing a branded error SnackBar.
abstract final class ErrorSnackbar {
  /// Shows a [SnackBar] with hotPink background and optional retry action.
  static void show(
    BuildContext context,
    String message, {
    VoidCallback? onRetry,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: ColorTokens.hotPink,
          content: Text(
            message,
            style: const TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: ColorTokens.cloudWhite,
            ),
          ),
          action: onRetry != null
              ? SnackBarAction(
                  label: 'Retry',
                  textColor: ColorTokens.cloudWhite,
                  onPressed: onRetry,
                )
              : null,
        ),
      );
  }
}
