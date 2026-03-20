import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import 'package:roam/core/services/emulator_service.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/core/utils/validators.dart';
import 'package:roam/features/onboarding/logic/auth_cubit.dart';
import 'package:roam/features/onboarding/logic/auth_state.dart';
import 'package:roam/features/onboarding/presentation/widgets/otp_input.dart';
import 'package:roam/features/onboarding/presentation/widgets/phone_input_field.dart';
import 'package:roam/shared/theme/color_tokens.dart';
import 'package:roam/shared/widgets/brand_gradient_button.dart';
import 'package:roam/shared/widgets/brand_gradient_text.dart';
import 'package:roam/shared/widgets/error_snackbar.dart';
import 'package:roam/shared/widgets/section_header.dart';

/// Phone authentication screen — enter phone number, receive OTP, verify.
class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key});

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  String _phoneNumber = '';

  /// Stored locally so it persists across state transitions
  /// (e.g. codeSent -> verifying -> error).
  String? _verificationId;

  bool get _isPhoneValid => Validators.isValidPhone(_phoneNumber);

  void _onPhoneChanged(String phone) {
    setState(() => _phoneNumber = phone);
  }

  Future<void> _onSendCode() async {
    if (!_isPhoneValid) return;
    await HapticFeedback.lightImpact();
    AppLogger.info('Sending verification code', tag: 'PhoneAuth');
    if (!mounted) return;
    await context.read<AuthCubit>().sendVerificationCode(_phoneNumber);
  }

  Future<void> _onOtpCompleted(String otp) async {
    final vId = _verificationId;
    if (vId == null) return;
    AppLogger.info('OTP entered, verifying', tag: 'PhoneAuth');
    await context.read<AuthCubit>().verifyOtp(
          verificationId: vId,
          smsCode: otp,
        );
  }

  Future<void> _onResendCode() async {
    await HapticFeedback.lightImpact();
    AppLogger.info('Resending verification code', tag: 'PhoneAuth');
    if (!mounted) return;
    await context.read<AuthCubit>().sendVerificationCode(_phoneNumber);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            codeSent: (verificationId) {
              _verificationId = verificationId;
            },
            error: (message) {
              ErrorSnackbar.show(context, message);
            },
          );
        },
        builder: (context, state) {
          final isCodeSent = _verificationId != null;

          final isVerifying = state.maybeWhen(
            verifying: () => true,
            orElse: () => false,
          );

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(48),

                    // Brand header
                    Center(
                      child: BrandGradientText(
                        child: Text(
                          'Roam',
                          style: theme.textTheme.displaySmall?.copyWith(
                            fontFamily: 'Syne',
                            fontWeight: FontWeight.w800,
                            fontSize: 32,
                          ),
                        ),
                      ),
                    ),
                    const Gap(8),
                    Center(
                      child: Text(
                        'Connect. Explore. Meet.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: ColorTokens.silver,
                          fontFamily: 'DMSans',
                          fontSize: 16,
                        ),
                      ),
                    ),

                    const Gap(48),

                    // Phone number section
                    const SectionHeader(label: 'Phone Number'),
                    const Gap(12),
                    PhoneInputField(
                      onChanged: _onPhoneChanged,
                      onSubmitted: _isPhoneValid ? _onSendCode : null,
                      enabled: !isVerifying,
                    ),

                    const Gap(24),

                    // Send code button
                    SizedBox(
                      width: double.infinity,
                      child: BrandGradientButton(
                        key: const ValueKey('onboarding_continue'),
                        label: isCodeSent ? 'Resend code' : 'Send code \u2192',
                        onTap: _isPhoneValid && !isVerifying
                            ? _onSendCode
                            : null,
                      ),
                    ),

                    // Debug auto-login for emulator mode (iOS simulator
                    // can't use native phone auth due to missing APNs).
                    if (kDebugMode && EmulatorService.isEnabled) ...[
                      const Gap(16),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          key: const ValueKey('emulator_auto_login'),
                          onPressed: !isVerifying
                              ? () async {
                                  AppLogger.info(
                                    'Emulator auto-login triggered',
                                    tag: 'PhoneAuth',
                                  );
                                  if (!mounted) return;
                                  await context
                                      .read<AuthCubit>()
                                      .sendVerificationCode('+15551234567');
                                }
                              : null,
                          child: Text(
                            '[Debug] Auto-login (emulator)',
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              fontSize: 14,
                              color: ColorTokens.jade.withValues(alpha: 0.8),
                            ),
                          ),
                        ),
                      ),
                    ],

                    // OTP section — appears after code sent
                    if (isCodeSent) ...[
                      const Gap(32),
                      const SectionHeader(label: 'Verification Code'),
                      const Gap(12),
                      OtpInput(
                        onCompleted: _onOtpCompleted,
                        enabled: !isVerifying,
                      ),
                      const Gap(16),
                      Center(
                        child: TextButton(
                          onPressed: !isVerifying ? _onResendCode : null,
                          child: Text(
                            'Resend code',
                            style: TextStyle(
                              fontFamily: 'DMSans',
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isVerifying
                                  ? ColorTokens.silver.withValues(alpha: 0.4)
                                  : ColorTokens.silver,
                            ),
                          ),
                        ),
                      ),
                      if (isVerifying) ...[
                        const Gap(24),
                        const Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: ColorTokens.tangerine,
                            ),
                          ),
                        ),
                      ],
                    ],

                    const Gap(48),
                  ]
                      .animate()
                      .fadeIn(
                        duration: 300.ms,
                        curve: Curves.easeOut,
                      )
                      .slideY(
                        begin: 0.02,
                        end: 0,
                        duration: 300.ms,
                        curve: Curves.easeOut,
                      ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
