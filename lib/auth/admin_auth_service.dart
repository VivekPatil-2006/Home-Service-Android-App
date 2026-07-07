class AdminAuthService {
  static const String adminPassword = '989898';

  bool verifyPassword(String enteredPassword) {
    return enteredPassword.trim() == adminPassword;
  }
}