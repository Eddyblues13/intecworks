import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'bloc/auth_bloc.dart';
import 'bloc/auth_event.dart';
import 'bloc/auth_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  UserRole? _selectedRole;
  bool _agreedToTerms = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is UserRole && _selectedRole == null) {
      _selectedRole = args;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String get _roleLabel {
    switch (_selectedRole) {
      case UserRole.client:
        return 'Client';
      case UserRole.artisan:
        return 'Artisan';
      case UserRole.supplier:
        return 'Supplier';
      default:
        return '';
    }
  }

  String get _roleDescription {
    switch (_selectedRole) {
      case UserRole.client:
        return 'Book trusted artisans for home services';
      case UserRole.artisan:
        return 'Provide professional services and earn';
      case UserRole.supplier:
        return 'Supply materials to verified jobs';
      default:
        return '';
    }
  }

  IconData get _roleIcon {
    switch (_selectedRole) {
      case UserRole.client:
        return Icons.person_outline;
      case UserRole.artisan:
        return Icons.build_outlined;
      case UserRole.supplier:
        return Icons.inventory_2_outlined;
      default:
        return Icons.person_outline;
    }
  }

  Color get _roleColor {
    switch (_selectedRole) {
      case UserRole.client:
        return AppColors.info;
      case UserRole.artisan:
        return AppColors.success;
      case UserRole.supplier:
        return AppColors.warning;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.otpSent) {
          Navigator.of(context).pushNamed(
            AppRoutes.otpVerification,
            arguments: {
              'verificationId': state.verificationId ?? '',
              'phone': _phoneController.text.trim(),
            },
          );
        } else if (state.status == AuthStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Registration failed'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: AppBar(
          title: const Text('Create Account'),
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
                  SizedBox(height: 8.h),

                  // ── Role badge ──
                  if (_selectedRole != null)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                      decoration: BoxDecoration(
                        color: _roleColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: _roleColor.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              color: _roleColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Icon(
                              _roleIcon,
                              size: 20.sp,
                              color: _roleColor,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Registering as $_roleLabel',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: _roleColor,
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Text(
                                  _roleDescription,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: Icon(
                              Icons.swap_horiz,
                              size: 20.sp,
                              color: _roleColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                  SizedBox(height: 24.h),

                  // ── Full Name ──
                  AppTextField(
                    controller: _nameController,
                    labelText: 'Full Name',
                    hintText: 'Enter your full name',
                    prefixIcon: const Icon(Icons.person_outline),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Full name is required';
                      }
                      if (v.trim().length < 3) {
                        return 'Name must be at least 3 characters';
                      }
                      if (!v.trim().contains(' ')) {
                        return 'Enter first and last name';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),

                  // ── Phone Number (Verified via OTP) ──
                  AppTextField(
                    controller: _phoneController,
                    labelText: 'Phone Number',
                    hintText: '+234 800 000 0000',
                    keyboardType: TextInputType.phone,
                    prefixIcon: const Icon(Icons.phone_outlined),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Phone number is required';
                      }
                      final digits = v.replaceAll(RegExp(r'[^\d]'), '');
                      if (digits.length < 10 || digits.length > 15) {
                        return 'Enter a valid phone number';
                      }
                      return null;
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 12.w, top: 4.h),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 12.sp,
                          color: AppColors.info,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'A verification code will be sent to this number',
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: AppColors.info,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // ── Email ──
                  AppTextField(
                    controller: _emailController,
                    labelText: 'Email',
                    hintText: 'you@example.com',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email_outlined),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Email is required';
                      }
                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );
                      return emailRegex.hasMatch(v.trim())
                          ? null
                          : 'Enter a valid email';
                    },
                  ),
                  SizedBox(height: 16.h),

                  // ── Current Location ──
                  AppTextField(
                    controller: _locationController,
                    labelText: 'Current Location',
                    hintText: 'e.g. Lekki, Lagos',
                    prefixIcon: const Icon(Icons.location_on_outlined),
                    suffixIcon: IconButton(
                      icon: const Icon(
                        Icons.my_location,
                        color: AppColors.primary,
                      ),
                      tooltip: 'Use current location',
                      onPressed: _detectLocation,
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Current location is required';
                      }
                      if (v.trim().length < 3) {
                        return 'Enter a valid location';
                      }
                      return null;
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 12.w, top: 4.h),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 12.sp,
                          color: AppColors.secondaryText,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            'Used for matching you with nearby services',
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // ── Password ──
                  BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (prev, curr) =>
                        prev.obscurePassword != curr.obscurePassword,
                    builder: (context, state) {
                      return AppTextField(
                        controller: _passwordController,
                        labelText: 'Password',
                        hintText: 'Min. 8 characters, mixed case + number',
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
                        validator: _validatePassword,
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
                        controller: _confirmPasswordController,
                        labelText: 'Confirm Password',
                        hintText: 'Re-enter your password',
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
                  SizedBox(height: 20.h),

                  // ── Terms checkbox ──
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 24.w,
                        height: 24.h,
                        child: Checkbox(
                          value: _agreedToTerms,
                          activeColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          onChanged: (v) {
                            setState(() => _agreedToTerms = v ?? false);
                          },
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => _agreedToTerms = !_agreedToTerms);
                          },
                          child: Text.rich(
                            TextSpan(
                              text: 'I agree to the ',
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: AppColors.secondaryText,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: ', ',
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(
                                  text: ' & ',
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                                TextSpan(
                                  text: 'Service Guarantee',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 28.h),

                  // ── Submit button ──
                  BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (prev, curr) => prev.status != curr.status,
                    builder: (context, state) {
                      return AppButton(
                        text: 'Create Account',
                        isLoading: state.status == AuthStatus.loading,
                        onPressed: _agreedToTerms ? _submit : null,
                      );
                    },
                  ),
                  SizedBox(height: 16.h),

                  // ── Login link ──
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.login);
                      },
                      child: Text.rich(
                        TextSpan(
                          text: 'Already have an account? ',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.secondaryText,
                          ),
                          children: [
                            TextSpan(
                              text: 'Log in',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Password strength validator ──
  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Password is required';
    if (v.length < 8) return 'At least 8 characters required';
    if (!v.contains(RegExp(r'[A-Z]'))) return 'Include an uppercase letter';
    if (!v.contains(RegExp(r'[a-z]'))) return 'Include a lowercase letter';
    if (!v.contains(RegExp(r'[0-9]'))) return 'Include a number';
    if (!v.contains(RegExp(r'[!@#\$&*~%^()_+=\-\[\]{}|;:,.<>?/]'))) {
      return 'Include a special character';
    }
    return null;
  }

  // ── Location detection placeholder ──
  void _detectLocation() {
    // TODO: Integrate geolocator + geocoding for real GPS lookup
    // For now, show a hint to the user
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'GPS location detection coming soon. Please type your location.',
        ),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      final role = _selectedRole ?? UserRole.client;
      context.read<AuthBloc>()
        ..add(AuthRoleSelected(role))
        ..add(
          AuthRegisterRequested(
            fullName: _nameController.text.trim(),
            email: _emailController.text.trim(),
            phone: _phoneController.text.trim(),
            location: _locationController.text.trim(),
            password: _passwordController.text,
            role: role,
          ),
        );
    }
  }
}
