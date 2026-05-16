import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/feed_repository.dart';

class FetchSearchUseCase {
  final FeedRepository repository;

  FetchSearchUseCase(this.repository);

  Future<PaginatedResponse<Content>> call({
    int page = 1,
    required String deviceId,
    required String query,
    List<int> categoryIds = const [],
  }) {
    return repository.fetchSearchResults(
      page: page,
      deviceId: deviceId,
      query: query,
      categoryIds: categoryIds,
    );
  }
}
