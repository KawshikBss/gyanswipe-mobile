import 'package:flutter_riverpod/legacy.dart';
import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/feed_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/feed_repository.dart';
import 'package:gyanswipe_mobile/features/feed/domain/usecases/fetch_feed_use_case.dart';

final feedProvider = StateNotifierProvider<FeedNotifier, FeedState>((ref) {
  final apiClient = ApiClient();

  final dataSource = FeedRemoteDataSource(apiClient);
  final repo = FeedRepositoryImpl(dataSource);
  final useCase = FetchFeedUseCase(repo);

  return FeedNotifier(useCase);
});

class FeedState {
  final List<Content> data;
  final int currentPage;
  final bool hasMore;
  final bool isLoading;
  final String? error;

  FeedState({
    required this.data,
    required this.currentPage,
    required this.hasMore,
    required this.isLoading,
    this.error,
  });

  FeedState copyWith({
    List<Content>? data,
    int? currentPage,
    bool? hasMore,
    bool? isLoading,
    String? error,
  }) {
    return FeedState(
      data: data ?? this.data,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  factory FeedState.initial() => FeedState(
    data: [],
    currentPage: 1,
    hasMore: true,
    isLoading: false,
    error: null,
  );
}

class FeedNotifier extends StateNotifier<FeedState> {
  final FetchFeedUseCase fetchFeed;

  FeedNotifier(this.fetchFeed) : super(FeedState.initial());

  /// 🟢 Initial Load
  Future<void> fetchInitial() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final res = await fetchFeed(page: 1);

      state = FeedState(
        data: res.data,
        currentPage: res.currentPage,
        hasMore: res.hasMore,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 🔁 Infinite Scroll
  Future<void> fetchMore() async {
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final nextPage = state.currentPage + 1;

      final res = await fetchFeed(page: nextPage);

      state = state.copyWith(
        data: [...state.data, ...res.data],
        currentPage: res.currentPage,
        hasMore: res.hasMore,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 🔄 Refresh
  Future<void> refresh() async {
    await fetchInitial();
  }
}
