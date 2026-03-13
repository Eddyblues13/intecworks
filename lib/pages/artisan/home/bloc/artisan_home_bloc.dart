// ── Artisan Home BLoC ──
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/apis/artisan_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'artisan_home_event.dart';
import 'artisan_home_state.dart';

class ArtisanHomeBloc extends Bloc<ArtisanHomeEvent, ArtisanHomeState> {
  ArtisanHomeBloc() : super(const ArtisanHomeState()) {
    on<ArtisanHomeLoaded>(_onLoaded);
    on<ArtisanHomeRefreshed>(_onRefreshed);
    on<ArtisanJobMatchReceived>(_onMatchReceived);
    on<ArtisanJobMatchResponded>(_onMatchResponded);
  }

  Future<void> _onLoaded(
    ArtisanHomeLoaded event,
    Emitter<ArtisanHomeState> emit,
  ) async {
    emit(state.copyWith(status: ArtisanHomeStatus.loading));
    try {
      // Fetch dashboard and nearby jobs in parallel
      final results = await Future.wait([
        ArtisanAPI.getDashboard(),
        ArtisanAPI.getNearbyJobs(),
      ]);

      final dashboardJson = results[0] as Map<String, dynamic>;
      final nearbyJson = results[1] as List<dynamic>;

      // Parse profile from dashboard.profile
      ArtisanProfile? profile;
      if (dashboardJson['profile'] is Map<String, dynamic>) {
        profile = ArtisanProfile.fromJson(
          dashboardJson['profile'] as Map<String, dynamic>,
        );
      }

      // Parse nearby jobs
      final pendingMatches = nearbyJson
          .whereType<Map<String, dynamic>>()
          .map((e) => Job.fromJson(e))
          .toList();

      // Parse active jobs from dashboard
      final activeJobsList = dashboardJson['activeJobs'];
      final activeJobs = (activeJobsList is List)
          ? activeJobsList
                .whereType<Map<String, dynamic>>()
                .map((e) => Job.fromJson(e))
                .toList()
          : <Job>[];

      emit(
        state.copyWith(
          status: ArtisanHomeStatus.loaded,
          profile: profile,
          pendingMatches: pendingMatches,
          activeJobs: activeJobs,
          activeJobCount:
              (dashboardJson['activeJobCount'] as num?)?.toInt() ?? 0,
          completedJobCount:
              (dashboardJson['completedJobCount'] as num?)?.toInt() ?? 0,
          walletBalance:
              (dashboardJson['walletBalance'] as num?)?.toDouble() ?? 0.0,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ArtisanHomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshed(
    ArtisanHomeRefreshed event,
    Emitter<ArtisanHomeState> emit,
  ) async {
    add(const ArtisanHomeLoaded());
  }

  void _onMatchReceived(
    ArtisanJobMatchReceived event,
    Emitter<ArtisanHomeState> emit,
  ) {
    // Real-time match — just refresh the list
    add(const ArtisanHomeLoaded());
  }

  Future<void> _onMatchResponded(
    ArtisanJobMatchResponded event,
    Emitter<ArtisanHomeState> emit,
  ) async {
    try {
      if (event.accepted) {
        await ArtisanAPI.acceptJob(event.jobId);
      } else {
        await ArtisanAPI.declineJob(event.jobId);
      }
      // Refresh after response
      add(const ArtisanHomeLoaded());
    } catch (e) {
      emit(
        state.copyWith(
          status: ArtisanHomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
