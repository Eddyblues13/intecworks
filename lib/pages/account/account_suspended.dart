import 'package:flutter/material.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/global.dart';
import 'package:intecworks/common/routes/names.dart';

class AccountSuspendedPage extends StatelessWidget {
  const AccountSuspendedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.block_rounded, size: 80, color: AppColors.error),
                const SizedBox(height: 24),
                const Text(
                  'Account Suspended',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your account has been suspended due to a policy violation. '
                  'Please contact support for more information.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 40),
                OutlinedButton(
                  onPressed: () {
                    // TODO: Launch mailto or support chat
                  },
                  child: const Text('Contact Support'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Global.storageService.clearSession();
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                  child: const Text('Log Out'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
