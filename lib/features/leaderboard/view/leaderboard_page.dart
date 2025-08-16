import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quiz_with_leaderboard/core/theme/test_style.dart';
import 'package:flutter_quiz_with_leaderboard/widgets/empty_view.dart';
import 'package:hive_flutter/adapters.dart';


import '../../../core/services/storage/hive/hive_box_helper.dart';
import '../bloc/leaderboard_bloc.dart';
import '../bloc/leaderboard_event.dart';
import '../bloc/leaderboard_state.dart';

class LeaderboardPage extends StatelessWidget {
  const LeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LeaderboardBloc()..add(InitEvent()),
      child: BlocBuilder<LeaderboardBloc, LeaderboardState>(
        builder: (context, state) {
          return _buildPage(context);
        },
      ),
    );
  }

  Widget _buildPage(BuildContext context) {
    final bloc = BlocProvider.of<LeaderboardBloc>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Leaderboard")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ValueListenableBuilder(
            valueListenable: HiveBoxHelper().resultBox.listenable(),
            builder: (context, leaderboard, child) {
              if (leaderboard.isEmpty) {
                return EmptyView();
              }
              return ListView.separated(
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemCount: leaderboard.length,
                itemBuilder: (context, index) {
                  final entry = leaderboard.getAt(index);
                  return Card(
                    child: ListTile(
                      title: Row(
                        children: [
                          Expanded(child: Text(entry?.name ?? "Anonymous", style: titleTextStyle())),
                          Text("${entry?.score ?? 0}/${entry?.totalQuestions ?? 0}", style: titleTextStyle()),
                        ],
                      ),
                      leading: Text(
                        "${(index+1).toString()}.",
                        style: titleTextStyle(),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
