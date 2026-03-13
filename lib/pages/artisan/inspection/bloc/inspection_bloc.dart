import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'inspection_event.dart';
import 'inspection_state.dart';

class InspectionBloc extends Bloc<InspectionEvent, InspectionState> {
  InspectionBloc() : super(const InspectionState()) {
    on<InspectionFindingsChanged>(_onFindingsChanged);
    on<InspectionEstimatedDaysChanged>(_onDaysChanged);
    on<InspectionImageAdded>(_onImageAdded);
    on<InspectionImageRemoved>(_onImageRemoved);
    on<InspectionSubmitted>(_onSubmitted);
  }

  void _onFindingsChanged(
    InspectionFindingsChanged event,
    Emitter<InspectionState> emit,
  ) {
    emit(state.copyWith(findings: event.findings));
  }

  void _onDaysChanged(
    InspectionEstimatedDaysChanged event,
    Emitter<InspectionState> emit,
  ) {
    emit(state.copyWith(estimatedDays: event.days));
  }

  void _onImageAdded(
    InspectionImageAdded event,
    Emitter<InspectionState> emit,
  ) {
    emit(state.copyWith(images: [...state.images, event.imageUrl]));
  }

  void _onImageRemoved(
    InspectionImageRemoved event,
    Emitter<InspectionState> emit,
  ) {
    final updated = List<String>.from(state.images)..removeAt(event.index);
    emit(state.copyWith(images: updated));
  }

  Future<void> _onSubmitted(
    InspectionSubmitted event,
    Emitter<InspectionState> emit,
  ) async {
    if (!state.isValid) return;
    emit(state.copyWith(status: InspectionStatus.submitting));
    try {
      await ArtisanAPI.submitInspection(
        jobId: event.jobId,
        report: {
          'findings': state.findings,
          'estimatedDays': state.estimatedDays,
          'images': state.images,
        },
      );
      emit(state.copyWith(status: InspectionStatus.submitted));
    } catch (e) {
      emit(
        state.copyWith(
          status: InspectionStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
