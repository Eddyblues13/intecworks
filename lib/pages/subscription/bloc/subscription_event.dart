// ── Subscription BLoC Events ──
import 'package:equatable/equatable.dart';

abstract class SubscriptionEvent extends Equatable {
  const SubscriptionEvent();

  @override
  List<Object?> get props => [];
}

class SubscriptionStatusChecked extends SubscriptionEvent {
  const SubscriptionStatusChecked();
}

class SubscriptionPurchaseRequested extends SubscriptionEvent {
  final String planId;
  const SubscriptionPurchaseRequested(this.planId);

  @override
  List<Object?> get props => [planId];
}

class SubscriptionRenewed extends SubscriptionEvent {
  const SubscriptionRenewed();
}
