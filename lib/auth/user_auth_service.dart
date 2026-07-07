import 'dart:math';

class UserAuthService {
  String? _lastOtp;

  String generateOtp(String mobileNumber) {
    final digitsOnly = mobileNumber.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length != 10) {
      throw ArgumentError('Enter a valid 10-digit mobile number.');
    }

    final random = Random();
    _lastOtp = (100000 + random.nextInt(900000)).toString();
    return _lastOtp!;
  }

  bool verifyOtp(String enteredOtp) {
    return _lastOtp != null && enteredOtp.trim() == _lastOtp;
  }
}