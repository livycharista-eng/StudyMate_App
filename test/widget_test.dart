import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studymate/app/studymate_app.dart';

void main() {
  Future<void> pumpAt(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const StudyMateApp());
  }

  testWidgets('phone shell shows four sections in a bottom bar', (
    tester,
  ) async {
    await pumpAt(tester, const Size(400, 800));

    expect(find.text('StudyMate'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('Your deadlines and progress will show up here.'), findsOneWidget);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Schedule'));
    await tester.pumpAndSettle();
    expect(find.text('Your class timetable will show up here.'), findsOneWidget);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Tasks'));
    await tester.pumpAndSettle();
    expect(find.text('Your academic tasks will show up here.'), findsOneWidget);

    await tester.tap(find.widgetWithText(NavigationDestination, 'Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Your student profile will show up here.'), findsOneWidget);
  });

  testWidgets('wide shell uses a navigation rail', (tester) async {
    await pumpAt(tester, const Size(1200, 800));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.text('Tasks'));
    await tester.pumpAndSettle();
    expect(find.text('Your academic tasks will show up here.'), findsOneWidget);
  });
}
