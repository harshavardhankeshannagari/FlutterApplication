import 'dart:async';

class AuthRepository {
	Future<String> login({required String email, required String password}) async {
		await Future.delayed(const Duration(milliseconds: 800));
		final isEmailValid = RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$').hasMatch(email);
		final hasMin = password.length >= 8;
		final hasUpper = RegExp(r'[A-Z]').hasMatch(password);
		final hasLower = RegExp(r'[a-z]').hasMatch(password);
		final hasDigit = RegExp(r'[0-9]').hasMatch(password);
		final hasSymbol = RegExp(r'[^A-Za-z0-9]').hasMatch(password);
		if (!isEmailValid || !(hasMin && hasUpper && hasLower && hasDigit && hasSymbol)) {
			throw Exception('Invalid credentials');
		}
		return 'fake_jwt_token_${DateTime.now().millisecondsSinceEpoch}';
	}
} 