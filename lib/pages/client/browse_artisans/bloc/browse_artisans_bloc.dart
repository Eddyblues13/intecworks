import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'browse_artisans_event.dart';
import 'browse_artisans_state.dart';

class BrowseArtisansBloc
    extends Bloc<BrowseArtisansEvent, BrowseArtisansState> {
  BrowseArtisansBloc() : super(const BrowseArtisansState()) {
    on<BrowseArtisansLoaded>(_onLoaded);
    on<BrowseArtisansFilterUpdated>(_onFilterUpdated);
    on<BrowseArtisansRefreshed>(_onRefreshed);
  }

  Future<void> _onLoaded(
    BrowseArtisansLoaded event,
    Emitter<BrowseArtisansState> emit,
  ) async {
    emit(
      state.copyWith(
        status: BrowseArtisansStatus.loading,
        categoryId: event.categoryId,
      ),
    );
    await _fetch(emit);
  }

  Future<void> _onFilterUpdated(
    BrowseArtisansFilterUpdated event,
    Emitter<BrowseArtisansState> emit,
  ) async {
    emit(
      state.copyWith(
        status: BrowseArtisansStatus.loading,
        minRating: event.minRating,
        maxDistance: event.maxDistance,
        maxPrice: event.maxPrice,
        availableOnly: event.availableOnly,
      ),
    );
    await _fetch(emit);
  }

  Future<void> _onRefreshed(
    BrowseArtisansRefreshed event,
    Emitter<BrowseArtisansState> emit,
  ) async {
    emit(state.copyWith(status: BrowseArtisansStatus.loading));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<BrowseArtisansState> emit) async {
    try {
      final json = await ClientAPI.browseArtisans(
        categoryId: state.categoryId,
        minRating: state.minRating,
        maxDistance: state.maxDistance,
        maxPrice: state.maxPrice,
        availableOnly: state.availableOnly ? true : null,
      );
      final artisans = json
          .whereType<Map<String, dynamic>>()
          .map((e) => PublicArtisan.fromJson(e))
          .toList();
      emit(
        state.copyWith(status: BrowseArtisansStatus.loaded, artisans: artisans),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: BrowseArtisansStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
