import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mini/pages/halaman_login.dart';
import 'package:hr_mini/services/auth_service.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

@GenerateNiceMocks([MockSpec<AuthService>()])
import 'halaman_login_test.mocks.dart';

void main() {
  late MockAuthService auth;

  setUp(() => auth = MockAuthService());

  Widget buatApp() => Provider<AuthService>.value(
        value: auth,
        child: MaterialApp(
          home: const HalamanLogin(),
          routes: {
            '/karyawan': (_) => const Scaffold(body: Text('Halaman Karyawan')),
          },
        ),
      );

  final email = find.widgetWithText(TextFormField, 'Email Karyawan');
  final sandi = find.widgetWithText(TextFormField, 'Kata Sandi');

  Future<void> isiDanKirim(WidgetTester tester) async {
    await tester.enterText(email, 'admin@company.com');
    await tester.enterText(sandi, 'Admin123!');
    await tester.tap(find.text('Masuk'));
  }

  testWidgets('menampilkan judul, dua field, dan tombol', (tester) async {
    await tester.pumpWidget(buatApp());
    expect(find.text('HR System'), findsOneWidget);
    expect(email, findsOneWidget);
    expect(sandi, findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
  });

  testWidgets('validasi muncul saat form kosong dikirim', (tester) async {
    await tester.pumpWidget(buatApp());
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    expect(find.text('Email tidak boleh kosong'), findsOneWidget);
    expect(find.text('Kata sandi minimal 6 karakter'), findsOneWidget);
    verifyNever(
        auth.masuk(email: anyNamed('email'), password: anyNamed('password')));
  });

  testWidgets('submit memanggil masuk() lalu pindah halaman', (tester) async {
    when(auth.masuk(email: anyNamed('email'), password: anyNamed('password')))
        .thenAnswer((_) async => 'uid-1');

    await tester.pumpWidget(buatApp());
    await isiDanKirim(tester);
    await tester.pumpAndSettle();

    verify(auth.masuk(email: 'admin@company.com', password: 'Admin123!'))
        .called(1);
    expect(find.text('Halaman Karyawan'), findsOneWidget);
  });

  testWidgets('saat loading tombol diganti indikator', (tester) async {
    final selesai = Completer<String>();
    when(auth.masuk(email: anyNamed('email'), password: anyNamed('password')))
        .thenAnswer((_) => selesai.future);

    await tester.pumpWidget(buatApp());
    await isiDanKirim(tester);
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Masuk'), findsNothing);

    selesai.complete('uid-1');
    await tester.pumpAndSettle();
    expect(find.text('Halaman Karyawan'), findsOneWidget);
  });

  testWidgets('pesan error tampil saat login gagal', (tester) async {
    when(auth.masuk(email: anyNamed('email'), password: anyNamed('password')))
        .thenThrow(const AuthException('Password salah.'));

    await tester.pumpWidget(buatApp());
    await isiDanKirim(tester);
    await tester.pump();

    expect(find.text('Password salah.'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}