// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:note_app/main.dart';
import 'package:note_app/controllers/app_controller.dart';
import 'package:note_app/controllers/auth_controller.dart';
import 'package:note_app/controllers/note_controller.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    Get.put(AppController());
    Get.put(AuthController());
    Get.put(NoteController());
    await tester.pumpWidget( MyApp());
    await tester.pump(const Duration(milliseconds: 1600));
    expect(find.byType(MyApp), findsOneWidget);
  });
}
