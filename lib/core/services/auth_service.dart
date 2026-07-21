class AuthService {
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return email.isNotEmpty && password.length >= 4;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    return name.isNotEmpty && email.isNotEmpty && password.length >= 4;
  }
}
