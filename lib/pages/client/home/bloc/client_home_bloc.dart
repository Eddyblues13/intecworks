// ── Client Home BLoC ──
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'client_home_event.dart';
import 'client_home_state.dart';

class ClientHomeBloc extends Bloc<ClientHomeEvent, ClientHomeState> {
  ClientHomeBloc() : super(const ClientHomeState()) {
    on<ClientHomeLoaded>(_onLoaded);
    on<ClientHomeRefreshed>(_onRefreshed);
    on<ClientHomeCategorySelected>(_onCategorySelected);
  }

  Future<void> _onLoaded(
    ClientHomeLoaded event,
    Emitter<ClientHomeState> emit,
  ) async {
    emit(state.copyWith(status: ClientHomeStatus.loading));
    try {
      final results = await Future.wait([
        ClientAPI.getDashboard(),
        ClientAPI.getCategories(),
      ]);

      final dashboard = results[0] as Map<String, dynamic>;
      final categoriesJson = results[1] as List<dynamic>;

      final categories = categoriesJson
          .whereType<Map<String, dynamic>>()
          .map((e) => JobCategory.fromJson(e))
          .toList();

      // Parse lists safely — backend may return lists or counts
      List<Job> _parseJobList(dynamic value) {
        if (value is List) {
          return value
              .whereType<Map<String, dynamic>>()
              .map((e) => Job.fromJson(e))
              .toList();
        }
        return [];
      }

      List<PublicArtisan> _parseArtisanList(dynamic value) {
        if (value is List) {
          return value
              .whereType<Map<String, dynamic>>()
              .map((e) => PublicArtisan.fromJson(e))
              .toList();
        }
        return [];
      }

      final activeJobs = _parseJobList(dashboard['activeJobs']);
      final completedJobs = _parseJobList(dashboard['completedJobs']);
      final recommended = _parseArtisanList(dashboard['recommendedArtisans']);
      final recentlyHired = _parseArtisanList(dashboard['recentlyHired']);
      final pendingRequests =
          (dashboard['pendingRequests'] as num?)?.toInt() ?? 0;
      final activeJobCount =
          (dashboard['activeJobCount'] as num?)?.toInt() ?? activeJobs.length;
      final pendingJobCount =
          (dashboard['pendingJobCount'] as num?)?.toInt() ?? pendingRequests;
      final completedJobCount =
          (dashboard['completedJobCount'] as num?)?.toInt() ??
          completedJobs.length;

      emit(
        state.copyWith(
          status: ClientHomeStatus.loaded,
          categories: categories,
          activeJobs: activeJobs,
          completedJobs: completedJobs,
          recommendedArtisans: recommended,
          recentlyHired: recentlyHired,
          activeJobCount: activeJobCount,
          pendingJobCount: pendingJobCount,
          completedJobCount: completedJobCount,
          pendingRequests: pendingRequests,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ClientHomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ClientHomeRefreshed event,
    Emitter<ClientHomeState> emit,
  ) async {
    add(const ClientHomeLoaded());
  }

  void _onCategorySelected(
    ClientHomeCategorySelected event,
    Emitter<ClientHomeState> emit,
  ) {
    // Handled by UI navigation
  }
}
