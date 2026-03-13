import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'completion_event.dart';
import 'completion_state.dart';

class CompletionBloc extends Bloc<CompletionEvent, CompletionState> {
  CompletionBloc() : super(const CompletionState()) {
    on<CompletionBeforeImageAdded>(_onBeforeAdded);
    on<CompletionAfterImageAdded>(_onAfterAdded);
    on<CompletionNotesChanged>(_onNotesChanged);
    on<CompletionSubmitted>(_onSubmitted);
  }

  void _onBeforeAdded(
    CompletionBeforeImageAdded event,
    Emitter<CompletionState> emit,
  ) {
    emit(state.copyWith(beforeImages: [...state.beforeImages, event.url]));
  }

  void _onAfterAdded(
    CompletionAfterImageAdded event,
    Emitter<CompletionState> emit,
  ) {
    emit(state.copyWith(afterImages: [...state.afterImages, event.url]));
  }

  void _onNotesChanged(
    CompletionNotesChanged event,
    Emitter<CompletionState> emit,
  ) {
    emit(state.copyWith(notes: event.notes));
  }

  Future<void> _onSubmitted(
    CompletionSubmitted event,
    Emitter<CompletionState> emit,
  ) async {
    if (!state.isValid) return;
    emit(state.copyWith(status: CompletionStatus.submitting));
    try {
      // Upload before + after photos, then mark complete
      await ArtisanAPI.uploadBeforePhotos(
        jobId: event.jobId,
        imageUrls: state.beforeImages,
      );
      await ArtisanAPI.uploadAfterPhotos(
        jobId: event.jobId,
        imageUrls: state.afterImages,
      );
      await ArtisanAPI.markComplete(
        jobId: event.jobId,
        notes: state.notes.isNotEmpty ? state.notes : null,
      );
      emit(state.copyWith(status: CompletionStatus.submitted));
    } catch (e) {
      emit(
        state.copyWith(
          status: CompletionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
