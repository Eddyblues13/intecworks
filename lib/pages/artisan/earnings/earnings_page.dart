import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/wallet_card.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'bloc/earnings_bloc.dart';
import 'bloc/earnings_event.dart';
import 'bloc/earnings_state.dart';

class EarningsPage extends StatefulWidget {
  const EarningsPage({super.key});

  @override
  State<EarningsPage> createState() => _EarningsPageState();
}

class _EarningsPageState extends State<EarningsPage> {
  @override
  void initState() {
    super.initState();
    context.read<EarningsBloc>().add(const EarningsLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Earnings'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocBuilder<EarningsBloc, EarningsState>(
        builder: (context, state) {
          if (state.status == EarningsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<EarningsBloc>().add(const EarningsRefreshed());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── Wallet card ──
                WalletCard(
                  balance: state.balance,
                  pendingPayout: state.pendingPayout,
                ),
                const SizedBox(height: 24),

                // ── Transactions ──
                const Text(
                  'Recent Transactions',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),

                if (state.transactions.isEmpty)
                  const EmptyStateWidget(
                    icon: Icons.receipt_long_outlined,
                    title: 'No transactions yet',
                    subtitle: 'Your earnings will appear here.',
                  )
                else
                  ...state.transactions.map(
                    (tx) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: tx.type == 'credit'
                                  ? AppColors.success.withValues(alpha: 0.1)
                                  : AppColors.error.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              tx.type == 'credit'
                                  ? Icons.arrow_downward
                                  : Icons.arrow_upward,
                              color: tx.type == 'credit'
                                  ? AppColors.success
                                  : AppColors.error,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tx.description ?? tx.type,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (tx.createdAt != null)
                                  Text(
                                    '${tx.createdAt!.day}/${tx.createdAt!.month}/${tx.createdAt!.year}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.tertiaryText,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Text(
                            '${tx.type == 'credit' ? '+' : '-'}R ${tx.amount.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: tx.type == 'credit'
                                  ? AppColors.success
                                  : AppColors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
