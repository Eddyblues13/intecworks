import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'scope_event.dart';
import 'scope_state.dart';

class ScopeBloc extends Bloc<ScopeEvent, ScopeState> {
  ScopeBloc() : super(const ScopeState()) {
    on<ScopeClassificationSelected>(_onSelected);
    on<ScopeSubmitted>(_onSubmitted);
  }

  void _onSelected(
    ScopeClassificationSelected event,
    Emitter<ScopeState> emit,
  ) {
    emit(state.copyWith(classification: event.classification));
  }

  Future<void> _onSubmitted(
    ScopeSubmitted event,
    Emitter<ScopeState> emit,
  ) async {
    if (state.classification == null) return;
    emit(state.copyWith(status: ScopeStatus.submitting));
    try {
      await ArtisanAPI.submitScopeClassification(
        jobId: event.jobId,
        data: {'classification': state.classification!.name},
      );
      emit(state.copyWith(status: ScopeStatus.submitted));
    } catch (e) {
      emit(
        state.copyWith(status: ScopeStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
