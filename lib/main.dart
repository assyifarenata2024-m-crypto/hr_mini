import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'logic/karyawan_notifier.dart';
import 'pages/halaman_karyawan.dart';
import 'pages/halaman_login.dart';
import 'services/auth_repository.dart';
import 'services/auth_service.dart';

void main() => runApp(const HrApp());

class HrApp extends StatelessWidget {
  const HrApp({super.key, this.repo});
  final AuthRepository? repo;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(
          create: (_) => AuthService(repo: repo ?? FakeAuthRepository()),
        ),
        ChangeNotifierProvider(
          create: (_) => KaryawanNotifier()..isiDataContoh(),
        ),
      ],
      child: MaterialApp(
        title: 'HR Mini',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        initialRoute: '/',
        routes: {
          '/': (_) => const HalamanLogin(),
          '/karyawan': (_) => const HalamanKaryawan(),
        },
      ),
    );
  }
}