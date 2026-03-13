// ── Subscription BLoC ──
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'subscription_event.dart';
import 'subscription_state.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  SubscriptionBloc() : super(const SubscriptionState()) {
    on<SubscriptionStatusChecked>(_onStatusChecked);
    on<SubscriptionPurchaseRequested>(_onPurchase);
    on<SubscriptionRenewed>(_onRenew);
  }

  Future<void> _onStatusChecked(
    SubscriptionStatusChecked event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(state.copyWith(formStatus: SubscriptionFormStatus.loading));
    try {
      // TODO: Call SubscriptionAPI.checkStatus()
      await Future.delayed(const Duration(milliseconds: 500));
      emit(
        state.copyWith(
          formStatus: SubscriptionFormStatus.success,
          subscriptionStatus: SubscriptionStatus.none,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          formStatus: SubscriptionFormStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onPurchase(
    SubscriptionPurchaseRequested event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(state.copyWith(formStatus: SubscriptionFormStatus.loading));
    try {
      // TODO: Call SubscriptionAPI.purchase(planId)
      await Future.delayed(const Duration(seconds: 1));
      emit(
        state.copyWith(
          formStatus: SubscriptionFormStatus.success,
          subscriptionStatus: SubscriptionStatus.active,
          expiryDate: DateTime.now().add(const Duration(days: 30)),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          formStatus: SubscriptionFormStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRenew(
    SubscriptionRenewed event,
    Emitter<SubscriptionState> emit,
  ) async {
    emit(state.copyWith(formStatus: SubscriptionFormStatus.loading));
    try {
      // TODO: Call SubscriptionAPI.renew()
      await Future.delayed(const Duration(seconds: 1));
      emit(
        state.copyWith(
          formStatus: SubscriptionFormStatus.success,
          subscriptionStatus: SubscriptionStatus.active,
          expiryDate: DateTime.now().add(const Duration(days: 30)),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          formStatus: SubscriptionFormStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
