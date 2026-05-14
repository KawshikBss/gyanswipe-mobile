import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/content_repository.dart';

class GetContentUseCase {
  final ContentRepository repository;

  GetContentUseCase(this.repository);

  Future<Content> call(String id, String deviceId) {
    return repository.getContent(id, deviceId);
  }
}
