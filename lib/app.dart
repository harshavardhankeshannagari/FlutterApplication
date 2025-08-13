import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'data/api/picsum_api.dart';
import 'data/repositories/auth_repository.dart';
import 'feature/home/bloc/home_bloc.dart';
import 'feature/home/view/home_screen.dart';
import 'feature/login/bloc/login_bloc.dart';
import 'feature/login/view/login_screen.dart';

class App extends StatelessWidget {
	const App({super.key});

	@override
	Widget build(BuildContext context) {
		final authRepository = AuthRepository();
		final picsumApi = PicsumApiClient();
		return MultiRepositoryProvider(
			providers: [
				RepositoryProvider.value(value: authRepository),
				RepositoryProvider.value(value: picsumApi),
			],
			child: MultiBlocProvider(
				providers: [
					BlocProvider(create: (_) => LoginBloc(authRepository: authRepository)),
					BlocProvider(create: (_) => HomeBloc(apiClient: picsumApi)..add(HomeRequested())),
				],
				child: MaterialApp(
					title: 'Findoc Assignment',
					theme: ThemeData(
						textTheme: GoogleFonts.montserratTextTheme(),
						colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
						useMaterial3: true,
					),
					initialRoute: '/login',
					routes: {
						'/login': (_) => const LoginScreen(),
						'/home': (_) => const HomeScreen(),
					},
				),
			),
		);
	}
} 