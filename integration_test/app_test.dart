import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mini/main.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login -> cari karyawan -> keluar', (tester) async {
    await tester.pumpWidget(const HrApp());
    await tester.pumpAndSettle();

    expect(find.text('HR System'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Karyawan'),
      'admin@company.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Kata Sandi'),
      'Admin123!',
    );
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Karyawan'), findsOneWidget);
    expect(find.byType(ListView), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Budi 10');
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ListTile, 'Budi 10'), findsOneWidget);

    await tester.tap(find.byTooltip('Keluar'));
    await tester.pumpAndSettle();
    expect(find.text('HR System'), findsOneWidget);
  });
}