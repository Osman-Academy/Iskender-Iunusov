class AuthRepository {
  bool _isLoggedIn = false;
  String? _userToken;

  /// Имитируем логин
  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 2)); // имитация запроса
    if (username.isNotEmpty && password.isNotEmpty) {
      _isLoggedIn = true;
      _userToken = "fake_token_123";
      return true;
    }
    return false;
  }

  /// Имитируем логаут
  Future<void> logout() async {
    await Future.delayed(const Duration(seconds: 1));
    _isLoggedIn = false;
    _userToken = null;
  }

  bool get isLoggedIn => _isLoggedIn;
  String? get userToken => _userToken;
}
