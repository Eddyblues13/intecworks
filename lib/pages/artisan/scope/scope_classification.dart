import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/app_button.dart';
import 'bloc/scope_bloc.dart';
import 'bloc/scope_event.dart';
import 'bloc/scope_state.dart';

class ScopeClassificationPage extends StatelessWidget {
  final Job job;
  const ScopeClassificationPage({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ScopeBloc, ScopeState>(
      listener: (context, state) {
        if (state.status == ScopeStatus.submitted) {
          if (state.classification == ScopeClassification.projectReferral) {
            Navigator.pushReplacementNamed(
              context,
              AppRoutes.projectReferralForm,
              arguments: job,
            );
          } else {
            Navigator.pushReplacementNamed(
              context,
              AppRoutes.quoteCreate,
              arguments: job,
            );
          }
        }
        if (state.status == ScopeStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Failed')),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: AppBar(
            title: const Text('Scope Classification'),
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.whiteText,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Based on your inspection, classify the scope of this job:',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 24),

                _ScopeOption(
                  title: 'Normal',
                  description: 'Job can be completed in ≤ 2 days',
                  icon: Icons.check_circle_outline,
                  color: AppColors.success,
                  selected: state.classification == ScopeClassification.normal,
                  onTap: () => context.read<ScopeBloc>().add(
                    const ScopeClassificationSelected(
                      ScopeClassification.normal,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                _ScopeOption(
                  title: 'Custom',
                  description: 'Requires 3–5 days to complete',
                  icon: Icons.build_circle_outlined,
                  color: AppColors.warning,
                  selected: state.classification == ScopeClassification.custom,
                  onTap: () => context.read<ScopeBloc>().add(
                    const ScopeClassificationSelected(
                      ScopeClassification.custom,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                _ScopeOption(
                  title: 'Project Referral',
                  description: 'Too large — needs > 5 days or specialised team',
                  icon: Icons.assignment_returned_outlined,
                  color: AppColors.info,
                  selected:
                      state.classification ==
                      ScopeClassification.projectReferral,
                  onTap: () => context.read<ScopeBloc>().add(
                    const ScopeClassificationSelected(
                      ScopeClassification.projectReferral,
                    ),
                  ),
                ),

                const Spacer(),

                AppButton(
                  text: 'Submit Classification',
                  isLoading: state.status == ScopeStatus.submitting,
                  onPressed: state.classification != null
                      ? () => context.read<ScopeBloc>().add(
                          ScopeSubmitted(job.id),
                        )
                      : null,
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ScopeOption extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _ScopeOption({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: 0.08) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? color : AppColors.divider,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: selected ? color : AppColors.primaryText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_circle, color: color)
            else
              Icon(Icons.radio_button_unchecked, color: AppColors.divider),
          ],
        ),
      ),
    );
  }
}
