import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'bloc/auth_bloc.dart';
import 'bloc/auth_event.dart';
import 'bloc/auth_state.dart';

/// Screen reached via deep-link from the password-reset email.
/// Receives the reset `token` via route arguments.
class ResetPasswordPage extends StatefulWidget {
  final Object? args;
  const ResetPasswordPage({super.key, this.args});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  String get _token {
    final args = widget.args;
    if (args is Map<String, dynamic>) return args['token'] as String? ?? '';
    if (args is String) return args;
    return '';
  }

  String get _email {
    final args = widget.args;
    if (args is Map<String, dynamic>) return args['email'] as String? ?? '';
    return '';
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.passwordResetComplete) {
          _showSuccessDialog();
        } else if (state.status == AuthStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Reset failed'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: AppBar(
          title: const Text('New Password'),
          backgroundColor: AppColors.primaryBackground,
          foregroundColor: AppColors.primaryText,
          elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 24.h),

                  Center(
                    child: Container(
                      width: 80.w,
                      height: 80.w,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.lock_open_rounded,
                        size: 40.sp,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),

                  Text(
                    'Create a new password that is at least 6 characters long.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppColors.secondaryText,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 32.h),

                  // ── New Password ──
                  BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (prev, curr) =>
                        prev.obscurePassword != curr.obscurePassword,
                    builder: (context, state) {
                      return AppTextField(
                        controller: _passwordController,
                        labelText: 'New Password',
                        hintText: 'Min. 6 characters',
                        obscureText: state.obscurePassword,
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            state.obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            context.read<AuthBloc>().add(
                              const AuthTogglePasswordVisibility(),
                            );
                          },
                        ),
                        validator: (v) => v != null && v.length >= 6
                            ? null
                            : 'Password must be at least 6 characters',
                      );
                    },
                  ),
                  SizedBox(height: 16.h),

                  // ── Confirm Password ──
                  BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (prev, curr) =>
                        prev.obscureConfirmPassword !=
                        curr.obscureConfirmPassword,
                    builder: (context, state) {
                      return AppTextField(
                        controller: _confirmController,
                        labelText: 'Confirm Password',
                        hintText: 'Re-enter your new password',
                        obscureText: state.obscureConfirmPassword,
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            state.obscureConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            context.read<AuthBloc>().add(
                              const AuthToggleConfirmPasswordVisibility(),
                            );
                          },
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Confirm your password';
                          }
                          return v == _passwordController.text
                              ? null
                              : 'Passwords do not match';
                        },
                      );
                    },
                  ),
                  SizedBox(height: 36.h),

                  BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (prev, curr) => prev.status != curr.status,
                    builder: (context, state) {
                      return AppButton(
                        text: 'Reset Password',
                        isLoading: state.status == AuthStatus.loading,
                        onPressed: _submit,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        AuthResetPasswordSubmitted(
          token: _token,
          email: _email,
          newPassword: _passwordController.text,
        ),
      );
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              size: 64.sp,
              color: AppColors.success,
            ),
            SizedBox(height: 16.h),
            Text(
              'Password Reset!',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Your password has been changed successfully. Please log in with your new password.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: AppColors.secondaryText),
            ),
            SizedBox(height: 24.h),
            AppButton(
              text: 'Go to Login',
              onPressed: () {
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
              },
            ),
          ],
        ),
      ),
    );
  }
}
