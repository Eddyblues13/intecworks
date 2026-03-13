import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/values/constant.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'bloc/auth_bloc.dart';
import 'bloc/auth_event.dart';
import 'bloc/auth_state.dart';

class OtpVerificationPage extends StatefulWidget {
  final Object? args;
  const OtpVerificationPage({super.key, this.args});

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  Timer? _resendTimer;
  int _resendCountdown = 0;

  String get _verificationId {
    final args = widget.args;
    if (args is Map<String, dynamic>) return args['verificationId'] ?? '';
    if (args is String) return args;
    return '';
  }

  String get _phoneDisplay {
    final args = widget.args;
    if (args is Map<String, dynamic>) {
      final phone = args['phone'] as String? ?? '';
      if (phone.length >= 4) {
        return '${'*' * (phone.length - 4)}${phone.substring(phone.length - 4)}';
      }
      return phone;
    }
    return '';
  }

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      AppConstants.otpLength,
      (_) => TextEditingController(),
    );
    _focusNodes = List.generate(AppConstants.otpLength, (_) => FocusNode());
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _startResendTimer() {
    _resendCountdown = AppConstants.otpResendCooldownSeconds;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown <= 0) {
        timer.cancel();
      } else {
        setState(() => _resendCountdown--);
      }
    });
  }

  String get _otpValue => _controllers.map((c) => c.text).join();

  void _onDigitEntered(int index, String value) {
    if (value.length == 1 && index < AppConstants.otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    // Auto-submit when all digits entered
    if (_otpValue.length == AppConstants.otpLength) {
      _submit();
    }
  }

  void _onKeyPressed(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.otpVerified) {
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(AppRoutes.splash, (route) => false);
        } else if (state.status == AuthStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Verification failed'),
              backgroundColor: AppColors.error,
            ),
          );
          // Clear all fields on error
          for (final c in _controllers) {
            c.clear();
          }
          _focusNodes[0].requestFocus();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: AppBar(
          title: const Text('Verify OTP'),
          backgroundColor: AppColors.primaryBackground,
          foregroundColor: AppColors.primaryText,
          elevation: 0,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 24.h),

              // ── Header ──
              Text(
                'Enter verification code',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryText,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'A ${AppConstants.otpLength}-digit code was sent to ${_phoneDisplay.isNotEmpty ? _phoneDisplay : "your phone"}.',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.secondaryText,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 40.h),

              // ── OTP Pin Fields ──
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(AppConstants.otpLength, (i) {
                  return Container(
                    width: 44.w,
                    height: 52.h,
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    child: KeyboardListener(
                      focusNode: FocusNode(),
                      onKeyEvent: (event) => _onKeyPressed(i, event),
                      child: TextFormField(
                        controller: _controllers[i],
                        focusNode: _focusNodes[i],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryText,
                        ),
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: AppColors.secondaryBackground,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: const BorderSide(
                              color: AppColors.divider,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: const BorderSide(
                              color: AppColors.primary,
                              width: 1.5,
                            ),
                          ),
                          contentPadding: EdgeInsets.zero,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: (val) => _onDigitEntered(i, val),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 36.h),

              // ── Verify button ──
              BlocBuilder<AuthBloc, AuthState>(
                buildWhen: (prev, curr) => prev.status != curr.status,
                builder: (context, state) {
                  return AppButton(
                    text: 'Verify',
                    isLoading: state.status == AuthStatus.loading,
                    onPressed: _otpValue.length == AppConstants.otpLength
                        ? _submit
                        : null,
                  );
                },
              ),
              SizedBox(height: 24.h),

              // ── Resend code ──
              Center(
                child: _resendCountdown > 0
                    ? Text(
                        'Resend code in $_resendCountdown s',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.tertiaryText,
                        ),
                      )
                    : TextButton(
                        onPressed: () {
                          context.read<AuthBloc>().add(
                            AuthOtpResendRequested(_verificationId),
                          );
                          _startResendTimer();
                        },
                        child: Text(
                          'Resend Code',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    context.read<AuthBloc>().add(
      AuthOtpSubmitted(otp: _otpValue, verificationId: _verificationId),
    );
  }
}
