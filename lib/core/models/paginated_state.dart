class PaginatedState<T> {
  final List<T> data;
  final bool hasMore;
  final bool isLoading;
  final int currentPage;
  final String? error;
  final String? query;
  final List<int>? categoryIds;

  const PaginatedState({
    required this.data,
    required this.hasMore,
    required this.isLoading,
    required this.currentPage,
    this.error,
    this.query,
    this.categoryIds,
  });

  PaginatedState<T> copyWith({
    List<T>? data,
    int? currentPage,
    bool? hasMore,
    bool? isLoading,
    String? error,
    String? query,
    List<int>? categoryIds,
  }) {
    return PaginatedState<T>(
      data: data ?? this.data,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      query: query ?? this.query,
      categoryIds: categoryIds ?? this.categoryIds,
    );
  }

  factory PaginatedState.initial() => PaginatedState<T>(
    data: [],
    currentPage: 1,
    hasMore: true,
    isLoading: false,
    error: null,
    query: null,
    categoryIds: null,
  );
}
