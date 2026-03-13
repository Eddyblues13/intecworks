import 'package:equatable/equatable.dart';
import 'package:intecworks/common/entities/entities.dart';

enum EarningsStatus { initial, loading, loaded, error }

class EarningsState extends Equatable {
  final EarningsStatus status;
  final double balance;
  final double pendingPayout;
  final List<Transaction> transactions;
  final String? errorMessage;

  const EarningsState({
    this.status = EarningsStatus.initial,
    this.balance = 0.0,
    this.pendingPayout = 0.0,
    this.transactions = const [],
    this.errorMessage,
  });

  EarningsState copyWith({
    EarningsStatus? status,
    double? balance,
    double? pendingPayout,
    List<Transaction>? transactions,
    String? errorMessage,
  }) {
    return EarningsState(
      status: status ?? this.status,
      balance: balance ?? this.balance,
      pendingPayout: pendingPayout ?? this.pendingPayout,
      transactions: transactions ?? this.transactions,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    balance,
    pendingPayout,
    transactions,
    errorMessage,
  ];
}
