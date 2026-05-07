import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/content_remote_data_source.dart';

abstract class ContentRepository {
  Future<Content> getContent(String id);
}

class ContentRepositoryImpl implements ContentRepository {
  final ContentRemoteDataSource remoteDataSource;

  ContentRepositoryImpl(this.remoteDataSource);
  @override
  Future<Content> getContent(String id) {
    return remoteDataSource.getContent(id);
  }
}
