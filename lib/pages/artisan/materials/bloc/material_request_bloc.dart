import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'material_request_event.dart';
import 'material_request_state.dart';

class MaterialRequestBloc
    extends Bloc<MaterialRequestEvent, MaterialRequestFormState> {
  MaterialRequestBloc() : super(const MaterialRequestFormState()) {
    on<MaterialItemAdded>(_onItemAdded);
    on<MaterialItemRemoved>(_onItemRemoved);
    on<MaterialRequestSubmitted>(_onSubmitted);
  }

  void _onItemAdded(
    MaterialItemAdded event,
    Emitter<MaterialRequestFormState> emit,
  ) {
    emit(state.copyWith(items: [...state.items, event.item]));
  }

  void _onItemRemoved(
    MaterialItemRemoved event,
    Emitter<MaterialRequestFormState> emit,
  ) {
    final updated = List.of(state.items)..removeAt(event.index);
    emit(state.copyWith(items: updated));
  }

  Future<void> _onSubmitted(
    MaterialRequestSubmitted event,
    Emitter<MaterialRequestFormState> emit,
  ) async {
    if (!state.isValid) return;
    emit(state.copyWith(status: MaterialRequestFormStatus.submitting));
    try {
      await ArtisanAPI.submitMaterialRequest(
        jobId: event.jobId,
        data: {'items': state.items.map((i) => i.toJson()).toList()},
      );
      emit(state.copyWith(status: MaterialRequestFormStatus.submitted));
    } catch (e) {
      emit(
        state.copyWith(
          status: MaterialRequestFormStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
