import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'package:intecworks/global.dart';
import 'bloc/verification_bloc.dart';
import 'bloc/verification_state.dart';

class VerificationRejectedPage extends StatelessWidget {
  const VerificationRejectedPage({super.key});

  Future<void> _logout(BuildContext context) async {
    await Global.storageService.clearSession();
    if (context.mounted) {
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationBloc, VerificationState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          appBar: AppBar(
            backgroundColor: AppColors.primaryBackground,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              color: AppColors.primaryText,
              onPressed: () => _logout(context),
            ),
            actions: [
              TextButton.icon(
                onPressed: () => _logout(context),
                icon: Icon(Icons.logout, size: 18.sp, color: AppColors.error),
                label: Text(
                  'Logout',
                  style: TextStyle(color: AppColors.error, fontSize: 13.sp),
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ── Icon ──
                    Container(
                      width: 120.w,
                      height: 120.w,
                      decoration: BoxDecoration(
                        color: AppColors.error.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.cancel_outlined,
                        size: 56.sp,
                        color: AppColors.error,
                      ),
                    ),
                    SizedBox(height: 32.h),

                    Text(
                      'Verification Rejected',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryText,
                      ),
                    ),
                    SizedBox(height: 12.h),

                    Text(
                      state.rejectionReason ??
                          'Your documents did not meet our requirements. Please review the reason below and re-upload.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: AppColors.secondaryText,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // ── Rejection reason card ──
                    if (state.rejectionReason != null &&
                        state.rejectionReason!.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: AppColors.error.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 18.sp,
                              color: AppColors.error,
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Reason for rejection',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.error,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    state.rejectionReason!,
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      color: AppColors.primaryText,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    SizedBox(height: 36.h),

                    // ── Re-upload CTA ──
                    AppButton(
                      text: 'Re-upload Documents',
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.verificationUpload);
                      },
                    ),
                    SizedBox(height: 12.h),

                    AppOutlineButton(
                      text: 'Contact Support',
                      onPressed: () {
                        // TODO: Open support chat or email
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
