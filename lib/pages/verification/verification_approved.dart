import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';

class VerificationApprovedPage extends StatelessWidget {
  const VerificationApprovedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── Success icon ──
                Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle_outline_rounded,
                    size: 56.sp,
                    color: AppColors.success,
                  ),
                ),
                SizedBox(height: 32.h),

                Text(
                  "You're Verified!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
                SizedBox(height: 12.h),

                Text(
                  'Your account has been approved. You can now start receiving jobs and building your reputation on IntecWorks.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: AppColors.secondaryText,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 32.h),

                // ── Benefits callout ──
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.success.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Column(
                    children: [
                      _BenefitRow(
                        icon: Icons.work_outline,
                        text: 'Receive and accept job matches',
                      ),
                      SizedBox(height: 8.h),
                      _BenefitRow(
                        icon: Icons.star_border_rounded,
                        text: 'Build your trust score with every job',
                      ),
                      SizedBox(height: 8.h),
                      _BenefitRow(
                        icon: Icons.account_balance_wallet_outlined,
                        text: 'Earn through our secure escrow system',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40.h),

                AppButton(
                  text: 'Go to Dashboard',
                  onPressed: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.splash,
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BenefitRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _BenefitRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20.sp, color: AppColors.success),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.primaryText,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
