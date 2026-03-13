import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'bloc/client_payments_bloc.dart';
import 'bloc/client_payments_event.dart';
import 'bloc/client_payments_state.dart';

class ClientPaymentsPage extends StatefulWidget {
  const ClientPaymentsPage({super.key});

  @override
  State<ClientPaymentsPage> createState() => _ClientPaymentsPageState();
}

class _ClientPaymentsPageState extends State<ClientPaymentsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ClientPaymentsBloc>().add(ClientPaymentsLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Payments'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocBuilder<ClientPaymentsBloc, ClientPaymentsState>(
        builder: (context, state) {
          if (state.status == ClientPaymentsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == ClientPaymentsStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.errorMessage ?? 'Something went wrong'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<ClientPaymentsBloc>().add(
                      ClientPaymentsRefreshed(),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state.payments.isEmpty) {
            return const Center(
              child: EmptyStateWidget(
                icon: Icons.payment_outlined,
                title: 'No payments yet',
                subtitle: 'Your payment history will appear here.',
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<ClientPaymentsBloc>().add(ClientPaymentsRefreshed());
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.payments.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                if (index == state.payments.length) {
                  // Load more trigger
                  context.read<ClientPaymentsBloc>().add(
                    ClientPaymentsLoadMore(),
                  );
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final payment = state.payments[index];
                return _PaymentTile(
                  payment: payment,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.clientPaymentDetail,
                    arguments: payment,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final PaymentRecord payment;
  final VoidCallback? onTap;

  const _PaymentTile({required this.payment, this.onTap});

  Color _statusColor() {
    switch (payment.status) {
      case 'completed':
        return AppColors.success;
      case 'pending':
        return AppColors.warning;
      case 'failed':
        return AppColors.error;
      case 'refunded':
        return AppColors.info;
      default:
        return AppColors.tertiaryText;
    }
  }

  IconData _statusIcon() {
    switch (payment.status) {
      case 'completed':
        return Icons.check_circle;
      case 'pending':
        return Icons.access_time;
      case 'failed':
        return Icons.error;
      case 'refunded':
        return Icons.replay;
      default:
        return Icons.circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _statusColor().withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(_statusIcon(), color: _statusColor(), size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Job ${payment.jobId.length > 8 ? payment.jobId.substring(0, 8) : payment.jobId}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${payment.method.toUpperCase()} • ${payment.status}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.tertiaryText,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'R${payment.amount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${payment.createdAt.day}/${payment.createdAt.month}/${payment.createdAt.year}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.tertiaryText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
