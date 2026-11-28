
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:studymate/app/app_shell.dart';
import 'package:studymate/data/repositories/task_repository.dart';
import 'package:studymate/data/repositories/schedule_repository.dart';
import 'package:studymate/data/repositories/study_session_repository.dart';
import 'package:studymate/features/auth/auth_screen.dart';
import 'package:studymate/features/tasks/tasks_view_model.dart';
import 'package:studymate/features/schedule/schedule_view_model.dart';
import 'package:studymate/features/timer/timer_view_model.dart';
import 'package:studymate/features/timer/study_statistics_view_model.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final user = snapshot.data;

        if (user != null) {
          return MultiProvider(
            key: ValueKey(user.uid),
            providers: [
              ChangeNotifierProvider(
                create: (_) => TasksViewModel(TaskRepository()),
              ),
              ChangeNotifierProvider(
                create: (_) => ScheduleViewModel(
                  ScheduleRepository(),
                ),
              ),
              ChangeNotifierProvider(
                create: (_) => StudyStatisticsViewModel(
                  StudySessionRepository(),
                ),
              ),
              ChangeNotifierProvider(
                create: (context) => TimerViewModel(
                  context.read<StudyStatisticsViewModel>(),
                ),
              ),
            ],
            child: const AppShell(),
          );
        }

        return const AuthScreen();
      },
    );
  }
}
