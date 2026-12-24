/// Kontrak sumber autentikasi (Firebase, REST API, atau palsu).
abstract class AuthRepository {
  Future<String> signIn({required String email, required String password});
  Future<void> signOut();
}

class AuthFailure implements Exception {
  final String code;
  const AuthFailure(this.code);
}

/// Implementasi palsu untuk latihan: satu akun, jeda seperti jaringan.
class FakeAuthRepository implements AuthRepository {
  static const _akun = {'admin@company.com': 'Admin123!'};

  @override
  Future<String> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!_akun.containsKey(email)) throw const AuthFailure('user-not-found');
    if (_akun[email] != password) throw const AuthFailure('wrong-password');
    return 'uid-admin';
  }

  @override
  Future<void> signOut() async {}
}