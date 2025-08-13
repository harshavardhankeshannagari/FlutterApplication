import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/home_bloc.dart';

class HomeScreen extends StatelessWidget {
	const HomeScreen({super.key});

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: const Text('Home')),
			body: BlocBuilder<HomeBloc, HomeState>(
				builder: (context, state) {
					if (state.status == HomeStatus.loading || state.status == HomeStatus.initial) {
						return const Center(child: CircularProgressIndicator());
					}
					if (state.status == HomeStatus.failure) {
						return const Center(child: Text('Failed to load images'));
					}
					return ListView.separated(
						padding: const EdgeInsets.symmetric(vertical: 12),
						itemCount: state.photos.length,
						separatorBuilder: (_, __) => const SizedBox(height: 12),
						itemBuilder: (context, index) {
							final photo = state.photos[index];
							final screenWidth = MediaQuery.of(context).size.width;
							final aspect = photo.width / photo.height;
							final imageHeight = screenWidth / aspect;
							return Padding(
								padding: const EdgeInsets.symmetric(horizontal: 12),
								child: Column(
									crossAxisAlignment: CrossAxisAlignment.start,
									children: [
										ClipRRect(
											borderRadius: BorderRadius.circular(8),
											child: Image.network(
												// Request a sized image to match width for better caching
												'https://picsum.photos/id/${photo.id}/${screenWidth.toInt()}/${imageHeight.toInt()}',
												width: screenWidth,
												height: imageHeight,
												fit: BoxFit.cover,
											),
										),
										const SizedBox(height: 8),
										Text(photo.author, style: GoogleFonts.montserrat(fontWeight: FontWeight.w600, fontSize: 16)),
										const SizedBox(height: 4),
										Text(
											'Image ${photo.id} • ${photo.width}x${photo.height}',
											maxLines: 2,
											overflow: TextOverflow.ellipsis,
											style: GoogleFonts.montserrat(fontWeight: FontWeight.w400, color: Colors.grey[700]),
										),
									],
								),
							);
						},
					);
				},
			),
		);
	}
} 