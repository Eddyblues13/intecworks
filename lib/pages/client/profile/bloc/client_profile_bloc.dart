import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'client_profile_event.dart';
import 'client_profile_state.dart';

class ClientProfileBloc extends Bloc<ClientProfileEvent, ClientProfileState> {
  ClientProfileBloc() : super(const ClientProfileState()) {
    on<ClientProfileLoaded>(_onLoaded);
    on<ClientProfileUpdated>(_onUpdated);
  }

  Future<void> _onLoaded(
    ClientProfileLoaded event,
    Emitter<ClientProfileState> emit,
  ) async {
    emit(state.copyWith(status: ClientProfileStatus.loading));
    try {
      final json = await ClientAPI.getProfile();
      final user = User.fromJson(json);
      emit(state.copyWith(status: ClientProfileStatus.loaded, user: user));
    } catch (e) {
      emit(
        state.copyWith(
          status: ClientProfileStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onUpdated(
    ClientProfileUpdated event,
    Emitter<ClientProfileState> emit,
  ) async {
    emit(state.copyWith(status: ClientProfileStatus.updating));
    try {
      final json = await ClientAPI.updateProfile(event.data);
      final user = User.fromJson(json);
      emit(state.copyWith(status: ClientProfileStatus.updated, user: user));
    } catch (e) {
      emit(
        state.copyWith(
          status: ClientProfileStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
