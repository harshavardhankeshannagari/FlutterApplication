part of 'login_bloc.dart';

class LoginState extends Equatable {
	final EmailInput email;
	final PasswordInput password;
	final bool isValid;
	final SubmissionStatus submissionStatus;

	const LoginState({
		this.email = const EmailInput.pure(),
		this.password = const PasswordInput.pure(),
		this.isValid = false,
		this.submissionStatus = SubmissionStatus.initial,
	});

	LoginState copyWith({
		EmailInput? email,
		PasswordInput? password,
		bool? isValid,
		SubmissionStatus? submissionStatus,
	}) {
		return LoginState(
			email: email ?? this.email,
			password: password ?? this.password,
			isValid: isValid ?? this.isValid,
			submissionStatus: submissionStatus ?? this.submissionStatus,
		);
	}

	@override
	List<Object?> get props => [email, password, isValid, submissionStatus];
} 