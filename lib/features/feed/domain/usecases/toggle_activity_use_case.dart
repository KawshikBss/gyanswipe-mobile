import 'package:gyanswipe_mobile/features/feed/data/sources/activity_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/activity_repository.dart';

class ToggleActivityUseCase {
  final ActivityRepository repository;

  ToggleActivityUseCase(this.repository);

  Future<ActiivityResponse> call({
    required int contentId,
    required String action,
  }) {
    return repository.toggleActivity(contentId: contentId, action: action);
  }
}
