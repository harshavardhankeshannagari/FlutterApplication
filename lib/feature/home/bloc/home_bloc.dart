import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/api/picsum_api.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
	final PicsumApiClient apiClient;
	HomeBloc({required this.apiClient}) : super(const HomeState()) {
		on<HomeRequested>(_onRequested);
	}

	Future<void> _onRequested(HomeRequested event, Emitter<HomeState> emit) async {
		try {
			emit(state.copyWith(status: HomeStatus.loading));
			final photos = await apiClient.fetchPhotos(limit: 10);
			emit(state.copyWith(status: HomeStatus.success, photos: photos));
		} catch (e) {
			emit(state.copyWith(status: HomeStatus.failure));
		}
	}
} 