part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
	final HomeStatus status;
	final List<PicsumPhoto> photos;
	const HomeState({this.status = HomeStatus.initial, this.photos = const []});

	HomeState copyWith({HomeStatus? status, List<PicsumPhoto>? photos}) {
		return HomeState(status: status ?? this.status, photos: photos ?? this.photos);
	}

	@override
	List<Object?> get props => [status, photos];
} 