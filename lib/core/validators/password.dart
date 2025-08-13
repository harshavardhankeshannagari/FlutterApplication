import 'package:formz/formz.dart';

enum PasswordValidationError { empty, tooShort, weak }

class PasswordInput extends FormzInput<String, PasswordValidationError> {
	const PasswordInput.pure() : super.pure('');
	const PasswordInput.dirty([String value = '']) : super.dirty(value);

	static final _lengthMin = 8;
	static final _upper = RegExp(r'[A-Z]');
	static final _lower = RegExp(r'[a-z]');
	static final _digit = RegExp(r'[0-9]');
	static final _symbol = RegExp(r'[^A-Za-z0-9]');

	@override
	PasswordValidationError? validator(String value) {
		if (value.isEmpty) return PasswordValidationError.empty;
		if (value.length < _lengthMin) return PasswordValidationError.tooShort;
		final hasUpper = _upper.hasMatch(value);
		final hasLower = _lower.hasMatch(value);
		final hasDigit = _digit.hasMatch(value);
		final hasSymbol = _symbol.hasMatch(value);
		return hasUpper && hasLower && hasDigit && hasSymbol ? null : PasswordValidationError.weak;
	}
} 