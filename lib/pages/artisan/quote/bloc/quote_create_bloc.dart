import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'quote_create_event.dart';
import 'quote_create_state.dart';

class QuoteCreateBloc extends Bloc<QuoteCreateEvent, QuoteCreateState> {
  QuoteCreateBloc() : super(const QuoteCreateState()) {
    on<QuoteItemAdded>(_onItemAdded);
    on<QuoteItemRemoved>(_onItemRemoved);
    on<QuoteTimelineChanged>(_onTimelineChanged);
    on<QuoteNotesChanged>(_onNotesChanged);
    on<QuoteCreateSubmitted>(_onSubmitted);
  }

  void _onItemAdded(QuoteItemAdded event, Emitter<QuoteCreateState> emit) {
    emit(state.copyWith(items: [...state.items, event.item]));
  }

  void _onItemRemoved(QuoteItemRemoved event, Emitter<QuoteCreateState> emit) {
    final updated = List.of(state.items)..removeAt(event.index);
    emit(state.copyWith(items: updated));
  }

  void _onTimelineChanged(
    QuoteTimelineChanged event,
    Emitter<QuoteCreateState> emit,
  ) {
    emit(state.copyWith(timeline: event.timeline));
  }

  void _onNotesChanged(
    QuoteNotesChanged event,
    Emitter<QuoteCreateState> emit,
  ) {
    emit(state.copyWith(notes: event.notes));
  }

  Future<void> _onSubmitted(
    QuoteCreateSubmitted event,
    Emitter<QuoteCreateState> emit,
  ) async {
    if (!state.isValid) return;
    emit(state.copyWith(status: QuoteCreateStatus.submitting));
    try {
      await ArtisanAPI.submitQuote(
        jobId: event.jobId,
        quoteData: {
          'items': state.items.map((i) => i.toJson()).toList(),
          'timeline': state.timeline,
          'notes': state.notes,
          'totalAmount': state.totalAmount,
          'laborTotal': state.laborTotal,
          'materialTotal': state.materialTotal,
        },
      );
      emit(state.copyWith(status: QuoteCreateStatus.submitted));
    } catch (e) {
      emit(
        state.copyWith(
          status: QuoteCreateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
