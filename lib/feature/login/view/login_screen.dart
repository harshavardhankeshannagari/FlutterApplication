import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/validators/email.dart';
import '../../../core/validators/password.dart';
import '../bloc/login_bloc.dart';

class LoginScreen extends StatelessWidget {
	const LoginScreen({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Login')),
			body: Padding(
				padding: const EdgeInsets.all(16),
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.stretch,
					children: [
						Text('Welcome', style: GoogleFonts.montserrat(fontSize: 24, fontWeight: FontWeight.w600)),
						const SizedBox(height: 24),
						BlocBuilder<LoginBloc, LoginState>(
							buildWhen: (p, c) => p.email != c.email,
							builder: (context, state) {
								return TextField(
									keyboardType: TextInputType.emailAddress,
									onChanged: (v) => context.read<LoginBloc>().add(LoginEmailChanged(v)),
									decoration: InputDecoration(
										labelText: 'Email',
										errorText: state.email.displayError != null ? 'Enter a valid email' : null,
									),
								);
							},
						),
						const SizedBox(height: 16),
						BlocBuilder<LoginBloc, LoginState>(
							buildWhen: (p, c) => p.password != c.password,
							builder: (context, state) {
								String? error;
								switch (state.password.displayError) {
									case PasswordValidationError.empty:
										error = 'Password is required';
										break;
									case PasswordValidationError.tooShort:
										error = 'Min 8 characters';
										break;
									case PasswordValidationError.weak:
										error = 'Must include upper, lower, digit, symbol';
										break;
									default:
								}
								return TextField(
									obscureText: true,
									onChanged: (v) => context.read<LoginBloc>().add(LoginPasswordChanged(v)),
									decoration: InputDecoration(labelText: 'Password', errorText: error),
								);
							},
						),
						const SizedBox(height: 24),
						BlocConsumer<LoginBloc, LoginState>(
							listener: (context, state) {
								if (state.submissionStatus == SubmissionStatus.success) {
									Navigator.of(context).pushReplacementNamed('/home');
								}
							},
							builder: (context, state) {
								return ElevatedButton(
									onPressed: state.submissionStatus == SubmissionStatus.inProgress
										? null
										: () => context.read<LoginBloc>().add(LoginSubmitted()),
									child: state.submissionStatus == SubmissionStatus.inProgress
										? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
										: const Text('Submit'),
								);
							},
						),
					],
				),
			),
		);
	}
} 