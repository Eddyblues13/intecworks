// ── Subscription BLoC State ──
import 'package:equatable/equatable.dart';
import 'package:intecworks/common/enums/enums.dart';

enum SubscriptionFormStatus { initial, loading, success, error }

class SubscriptionState extends Equatable {
  final SubscriptionFormStatus formStatus;
  final SubscriptionStatus subscriptionStatus;
  final DateTime? expiryDate;
  final String? errorMessage;

  const SubscriptionState({
    this.formStatus = SubscriptionFormStatus.initial,
    this.subscriptionStatus = SubscriptionStatus.none,
    this.expiryDate,
    this.errorMessage,
  });

  SubscriptionState copyWith({
    SubscriptionFormStatus? formStatus,
    SubscriptionStatus? subscriptionStatus,
    DateTime? expiryDate,
    String? errorMessage,
  }) {
    return SubscriptionState(
      formStatus: formStatus ?? this.formStatus,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      expiryDate: expiryDate ?? this.expiryDate,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    formStatus,
    subscriptionStatus,
    expiryDate,
    errorMessage,
  ];
}
