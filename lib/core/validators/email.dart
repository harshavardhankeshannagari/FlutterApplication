import 'package:formz/formz.dart';

enum EmailValidationError { invalid }

class EmailInput extends FormzInput<String, EmailValidationError> {
	const EmailInput.pure() : super.pure('');
	const EmailInput.dirty([String value = '']) : super.dirty(value);

	static final _regex = RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');

	@override
	EmailValidationError? validator(String value) {
		if (value.isEmpty) return EmailValidationError.invalid;
		return _regex.hasMatch(value) ? null : EmailValidationError.invalid;
	}
} 