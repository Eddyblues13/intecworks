import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'earnings_event.dart';
import 'earnings_state.dart';

class EarningsBloc extends Bloc<EarningsEvent, EarningsState> {
  EarningsBloc() : super(const EarningsState()) {
    on<EarningsLoaded>(_onLoaded);
    on<EarningsRefreshed>(_onRefreshed);
  }

  Future<void> _onLoaded(
    EarningsLoaded event,
    Emitter<EarningsState> emit,
  ) async {
    emit(state.copyWith(status: EarningsStatus.loading));
    try {
      final results = await Future.wait([
        ArtisanAPI.getWallet(),
        ArtisanAPI.getTransactions(),
      ]);

      final wallet = results[0] as Map<String, dynamic>;
      final txJson = results[1] as List<dynamic>;

      final transactions = txJson
          .whereType<Map<String, dynamic>>()
          .map((e) => Transaction.fromJson(e))
          .toList();

      emit(
        state.copyWith(
          status: EarningsStatus.loaded,
          balance: (wallet['balance'] as num?)?.toDouble() ?? 0.0,
          pendingPayout: (wallet['pendingBalance'] as num?)?.toDouble() ?? 0.0,
          transactions: transactions,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: EarningsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    EarningsRefreshed event,
    Emitter<EarningsState> emit,
  ) async {
    add(const EarningsLoaded());
  }
}
