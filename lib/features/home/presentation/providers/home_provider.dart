import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/providers/dio_provider.dart';
import '../../data/models/photo_model.dart';
import '../../data/repositories/home_repository_impl.dart';

// Repository Provider
final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return HomeRepositoryImpl(dio);
});

// State for the Home Screen
class HomeState {
  final List<Photo> photos;
  final bool isLoading;
  final String? errorMessage;
  final int page;

  HomeState({
    this.photos = const [],
    this.isLoading = false,
    this.errorMessage,
    this.page = 1,
  });

  HomeState copyWith({
    List<Photo>? photos,
    bool? isLoading,
    String? errorMessage,
    int? page,
  }) {
    return HomeState(
      photos: photos ?? this.photos,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      page: page ?? this.page,
    );
  }
}

// Controller (Notifier)
class HomeNotifier extends StateNotifier<HomeState> {
  final HomeRepository _repository;

  HomeNotifier(this._repository) : super(HomeState()) {
    loadPhotos();
  }

  Future<void> loadPhotos() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final newPhotos = await _repository.getCuratedPhotos(page: state.page);
      state = state.copyWith(
        photos: [...state.photos, ...newPhotos],
        isLoading: false,
        page: state.page + 1,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }
  
  Future<void> refresh() async {
    state = HomeState(); // Reset state
    await loadPhotos();
  }
}

final homeNotifierProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return HomeNotifier(repository);
});
