
import 'package:material_ui/material_ui.dart';
import 'package:studymate/core/theme/app_theme.dart';
import 'package:studymate/features/auth/auth_gate.dart';

class StudyMateApp extends StatelessWidget {
  const StudyMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyMate',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const AuthGate(),
    );
  }
}
