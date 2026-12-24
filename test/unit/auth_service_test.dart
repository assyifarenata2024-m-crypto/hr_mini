import 'package:flutter_test/flutter_test.dart';
import 'package:hr_mini/services/auth_repository.dart';
import 'package:hr_mini/services/auth_service.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateNiceMocks([MockSpec<AuthRepository>()])
import 'auth_service_test.mocks.dart';

void main() {
  late MockAuthRepository repo;
  late AuthService service;

  setUp(() {
    repo = MockAuthRepository();
    service = AuthService(repo: repo);
  });

  test('masuk() berhasil mengembalikan uid', () async {
    when(repo.signIn(
            email: anyNamed('email'), password: anyNamed('password')))
        .thenAnswer((_) async => 'uid-123');

    final uid = await service.masuk(
        email: 'admin@company.com', password: 'Admin123!');
    expect(uid, 'uid-123');
  });

  test('email dirapikan (trim + huruf kecil) sebelum dikirim', () async {
    when(repo.signIn(
            email: anyNamed('email'), password: anyNamed('password')))
        .thenAnswer((_) async => 'uid-123');

    await service.masuk(email: '  Admin@Company.COM  ', password: 'x');
    verify(repo.signIn(email: 'admin@company.com', password: 'x')).called(1);
  });

  test('user-not-found menjadi pesan Indonesia', () {
    when(repo.signIn(
            email: anyNamed('email'), password: anyNamed('password')))
        .thenThrow(const AuthFailure('user-not-found'));

    expect(
      () => service.masuk(email: 'x@x.com', password: '123456'),
      throwsA(isA<AuthException>()
          .having((e) => e.pesan, 'pesan', 'Email tidak terdaftar.')),
    );
  });

  test('wrong-password menjadi "Password salah."', () {
    when(repo.signIn(
            email: anyNamed('email'), password: anyNamed('password')))
        .thenThrow(const AuthFailure('wrong-password'));

    expect(
      () => service.masuk(email: 'x@x.com', password: 'salah'),
      throwsA(predicate<AuthException>((e) => e.pesan == 'Password salah.')),
    );
  });

  test('keluar() memanggil signOut tepat sekali', () async {
    await service.keluar();
    verify(repo.signOut()).called(1);
    verifyNoMoreInteractions(repo);
  });
}