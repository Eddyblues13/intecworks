import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'artisan_profile_event.dart';
import 'artisan_profile_state.dart';

class ArtisanProfileBloc
    extends Bloc<ArtisanProfileEvent, ArtisanProfileState> {
  ArtisanProfileBloc() : super(const ArtisanProfileState()) {
    on<ArtisanProfileLoaded>(_onLoaded);
    on<ArtisanProfileRefreshed>(_onRefreshed);
  }

  Future<void> _onLoaded(
    ArtisanProfileLoaded event,
    Emitter<ArtisanProfileState> emit,
  ) async {
    emit(state.copyWith(status: ArtisanProfileStatus.loading));
    try {
      final json = await ArtisanAPI.getProfile();
      final profile = json.isNotEmpty ? ArtisanProfile.fromJson(json) : null;
      emit(
        state.copyWith(status: ArtisanProfileStatus.loaded, profile: profile),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ArtisanProfileStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ArtisanProfileRefreshed event,
    Emitter<ArtisanProfileState> emit,
  ) async {
    add(const ArtisanProfileLoaded());
  }
}
