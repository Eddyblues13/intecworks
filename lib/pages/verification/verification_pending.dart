import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'package:intecworks/global.dart';

class VerificationPendingPage extends StatelessWidget {
  const VerificationPendingPage({super.key});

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
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 24.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── Animated hourglass icon ──
                Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.hourglass_top_rounded,
                    size: 56.sp,
                    color: AppColors.warning,
                  ),
                ),
                SizedBox(height: 32.h),

                Text(
                  'Verification Under Review',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
                SizedBox(height: 12.h),

                Text(
                  'Your documents have been submitted and are currently being reviewed by our team.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: AppColors.secondaryText,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 8.h),

                Text(
                  'This usually takes 24–48 hours.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.warning,
                  ),
                ),
                SizedBox(height: 40.h),

                // ── What to expect ──
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryBackground,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What happens next?',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryText,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      _InfoRow(
                        icon: Icons.notifications_active_outlined,
                        text:
                            "You'll get a notification when your review is complete",
                      ),
                      SizedBox(height: 8.h),
                      _InfoRow(
                        icon: Icons.check_circle_outline,
                        text: 'If approved, your dashboard unlocks immediately',
                      ),
                      SizedBox(height: 8.h),
                      _InfoRow(
                        icon: Icons.refresh_rounded,
                        text: 'If rejected, you can re-upload documents',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 36.h),

                AppOutlineButton(
                  text: 'Check Status',
                  onPressed: () {
                    // Re-route through splash gate — it reads the locally
                    // cached user profile (updated at login) to decide the
                    // correct destination.
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.splash,
                      (route) => false,
                    );
                  },
                ),
                SizedBox(height: 12.h),

                AppOutlineButton(
                  text: 'Logout',
                  onPressed: () => _logout(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18.sp, color: AppColors.primary),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.secondaryText,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
