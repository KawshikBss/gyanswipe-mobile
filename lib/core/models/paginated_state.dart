class PaginatedState<T> {
  final List<T> data;
  final bool hasMore;
  final bool isLoading;
  final int currentPage;
  final String? error;

  const PaginatedState({
    required this.data,
    required this.hasMore,
    required this.isLoading,
    required this.currentPage,
    this.error,
  });

  PaginatedState<T> copyWith({
    List<T>? data,
    int? currentPage,
    bool? hasMore,
    bool? isLoading,
    String? error,
  }) {
    return PaginatedState<T>(
      data: data ?? this.data,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  factory PaginatedState.initial() => PaginatedState<T>(
    data: [],
    currentPage: 1,
    hasMore: true,
    isLoading: false,
    error: null,
  );
}
