import 'package:flutter/material.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';

/// Success screen shown after completion proof submitted.
class WorkCompletedPage extends StatelessWidget {
  final Job? job;
  const WorkCompletedPage({super.key, this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.celebration, size: 80, color: AppColors.success),
              const SizedBox(height: 24),
              const Text(
                'Work Completed!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              const Text(
                'Completion proof submitted. The client will review and '
                'confirm the work. Your payment will be released once confirmed.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.secondaryText,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              AppButton(
                text: 'Back to Dashboard',
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.artisanHome,
                  (route) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
