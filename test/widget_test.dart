import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/services/study_service.dart';

void main() {
  testWidgets('app bootstraps with study home screen', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final studyService = StudyService(prefs);

    await tester.pumpWidget(MyApp(studyService: studyService));

    expect(find.text('日本語学習'), findsOneWidget);
    expect(find.text('今日の復習を始める'), findsOneWidget);
  });
}
