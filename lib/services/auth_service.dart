import 'auth_repository.dart';

class AuthException implements Exception {
  final String pesan;
  const AuthException(this.pesan);

  @override
  String toString() => pesan;
}

class AuthService {
  AuthService({required this._repo});
  final AuthRepository _repo;

  /// Mengembalikan uid; melempar AuthException berpesan Indonesia.
  Future<String> masuk({
    required String email,
    required String password,
  }) async {
    try {
      return await _repo.signIn(
        email: email.trim().toLowerCase(),
        password: password,
      );
    } on AuthFailure catch (e) {
      throw AuthException(pesanError(e.code));
    }
  }

  Future<void> keluar() => _repo.signOut();

  static String pesanError(String code) => switch (code) {
        'user-not-found' => 'Email tidak terdaftar.',
        'wrong-password' || 'invalid-credential' => 'Password salah.',
        'too-many-requests' => 'Terlalu banyak percobaan. Coba lagi nanti.',
        _ => 'Terjadi kesalahan ($code).',
      };
}