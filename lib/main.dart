
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:studymate/app/studymate_app.dart';
import 'package:studymate/data/local/hive_service.dart';
import 'package:studymate/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await HiveService.init();

  runApp(const StudyMateApp());
}
