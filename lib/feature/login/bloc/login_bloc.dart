import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:meta/meta.dart';
import '../../../core/validators/email.dart';
import '../../../core/validators/password.dart';
import '../../../data/repositories/auth_repository.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
	final AuthRepository authRepository;
	LoginBloc({required this.authRepository}) : super(const LoginState()) {
		on<LoginEmailChanged>(_onEmailChanged);
		on<LoginPasswordChanged>(_onPasswordChanged);
		on<LoginSubmitted>(_onSubmitted);
	}

	void _onEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
		final email = EmailInput.dirty(event.email);
		final isValid = Formz.validate([email, state.password]).isValid;
		emit(state.copyWith(email: email, isValid: isValid));
	}

	void _onPasswordChanged(LoginPasswordChanged event, Emitter<LoginState> emit) {
		final password = PasswordInput.dirty(event.password);
		final isValid = Formz.validate([state.email, password]).isValid;
		emit(state.copyWith(password: password, isValid: isValid));
	}

	Future<void> _onSubmitted(LoginSubmitted event, Emitter<LoginState> emit) async {
		final email = EmailInput.dirty(state.email.value);
		final password = PasswordInput.dirty(state.password.value);
		final isValid = Formz.validate([email, password]).isValid;
		emit(state.copyWith(email: email, password: password, isValid: isValid));
		if (!isValid) return;
		try {
			emit(state.copyWith(submissionStatus: SubmissionStatus.inProgress));
			await authRepository.login(email: email.value, password: password.value);
			emit(state.copyWith(submissionStatus: SubmissionStatus.success));
		} catch (_) {
			emit(state.copyWith(submissionStatus: SubmissionStatus.failure));
		}
	}
} 