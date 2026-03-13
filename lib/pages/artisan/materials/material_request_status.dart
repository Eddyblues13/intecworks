import 'package:flutter/material.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';

/// Simple status page showing material request status.
class MaterialRequestStatusPage extends StatelessWidget {
  final Job? job;
  const MaterialRequestStatusPage({super.key, this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Material Request Status'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.local_shipping_outlined,
                size: 80,
                color: AppColors.info,
              ),
              const SizedBox(height: 24),
              const Text(
                'Material Request Sent',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              const Text(
                'Suppliers have been notified. You will receive quotes shortly. '
                'The client will select a supplier and fund the purchase.',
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
