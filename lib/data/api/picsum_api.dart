import 'package:dio/dio.dart';

class PicsumPhoto {
	final String id;
	final String author;
	final int width;
	final int height;
	final String url;
	final String downloadUrl;

	PicsumPhoto({
		required this.id,
		required this.author,
		required this.width,
		required this.height,
		required this.url,
		required this.downloadUrl,
	});

	factory PicsumPhoto.fromJson(Map<String, dynamic> json) => PicsumPhoto(
		id: json['id'] as String,
		author: json['author'] as String,
		width: json['width'] as int,
		height: json['height'] as int,
		url: json['url'] as String,
		downloadUrl: json['download_url'] as String,
	);
}

class PicsumApiClient {
	final Dio _dio;
	PicsumApiClient([Dio? dio]) : _dio = dio ?? Dio(BaseOptions(baseUrl: 'https://picsum.photos'));

	Future<List<PicsumPhoto>> fetchPhotos({int page = 1, int limit = 10}) async {
		final response = await _dio.get('/v2/list', queryParameters: {
			'page': page,
			'limit': limit,
		});
		final data = response.data as List<dynamic>;
		return data.map((e) => PicsumPhoto.fromJson(e as Map<String, dynamic>)).toList();
	}
} 