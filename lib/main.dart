import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/study_home_screen.dart';
import 'services/study_service.dart';

void main() async {
  // Flutter のプラグイン初期化。非同期処理を行う場合は必須
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ja');
  // ❗️ SharedPreferences のインスタンスを作成してみましょう
  final prefs = await SharedPreferences.getInstance();

  final studyService = StudyService(prefs);

  runApp(MyApp(studyService: studyService));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.studyService});

  final StudyService studyService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Japanese Study App',
      home: StudyHomeScreen(studyService: studyService),
    );
  }
}
