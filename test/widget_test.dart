// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_quizprayer/main.dart';

void main() {
  testWidgets('Cek apakah aplikasi berhasil muncul', (WidgetTester tester) async {
    // Panggil nama class yang baru: DigitalAtelierApp
    await tester.pumpWidget(const DigitalAtelierApp());

    // Cek apakah tulisan judulnya muncul di layar
    expect(find.text('The Digital Atelier'), findsOneWidget);
  });
}