import 'package:flutter_bloc/flutter_bloc.dart';

import 'leaderboard_event.dart';
import 'leaderboard_state.dart';
class LeaderboardBloc extends Bloc<LeaderboardEvent, LeaderboardState> {
  LeaderboardBloc() : super(LeaderboardState().init()) {
    on<InitEvent>(_init);
  }

  void _init(LeaderboardEvent event, Emitter<LeaderboardState> emit) async {
    emit(state.copyWith());
  }
}