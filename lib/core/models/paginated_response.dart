class PaginatedResponse<T> {
  final List<T> data;
  final int currentPage;
  final int lastPage;

  PaginatedResponse({
    required this.data,
    required this.currentPage,
    required this.lastPage,
  });

  bool get hasMore => currentPage < lastPage;

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginatedResponse(
      data: (json['data'] as List)
          .map((item) => fromJsonT(item as Map<String, dynamic>))
          .toList(),
      currentPage: json['current_page'],
      lastPage: json['last_page'],
    );
  }
}
