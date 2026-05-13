import 'package:gyanswipe_mobile/features/feed/domain/repositories/activity_repository.dart';

class TrackViewUseCase {
  final ActivityRepository repository;

  TrackViewUseCase(this.repository);

  Future<String> call({required int contentId}) {
    return repository.trackView(contentId: contentId);
  }
}
