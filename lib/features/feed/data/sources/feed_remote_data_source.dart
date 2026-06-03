import 'dart:convert';
import 'dart:io';

import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/api/end_points.dart';
import 'package:gyanswipe_mobile/core/error/failures.dart';
import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';

class FeedRemoteDataSource {
  final ApiClient apiClient;

  FeedRemoteDataSource(this.apiClient);

  Future<PaginatedResponse<Content>> fetchFeeds({
    int page = 1,
    required String deviceId,
  }) async {
    try {
      final endpoint = EndPoints.feed;
      final response = await apiClient.get(endpoint, {
        'page': page,
        'device_id': deviceId,
      });
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return PaginatedResponse<Content>.fromJson(
          json,
          (item) => Content.fromJson(item),
        );
      } else {
        throw ServerFailure('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw NetworkFailure('No Internet connection');
    } on FormatException {
      throw DataParsingFailure('Error parsing data');
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }

  Future<PaginatedResponse<Content>> fetchSaved({
    int page = 1,
    required String deviceId,
  }) async {
    try {
      final endpoint = EndPoints.saved;
      final response = await apiClient.get(endpoint, {
        'page': page,
        'device_id': deviceId,
      });
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return PaginatedResponse<Content>.fromJson(
          json,
          (item) => Content.fromJson(item),
        );
      } else {
        throw ServerFailure('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw NetworkFailure('No Internet connection');
    } on FormatException {
      throw DataParsingFailure('Error parsing data');
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }

  Future<PaginatedResponse<Content>> fetchSearchResults({
    int page = 1,
    required String deviceId,
    required String query,
    List<int> categoryIds = const [],
  }) async {
    try {
      final endpoint = EndPoints.search;
      final response = await apiClient.get(endpoint, {
        'page': page,
        'device_id': deviceId,
        'query': query,
        'categories': {categoryIds.join(',')},
      });
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return PaginatedResponse<Content>.fromJson(
          json,
          (item) => Content.fromJson(item),
        );
      } else {
        throw ServerFailure('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw NetworkFailure('No Internet connection');
    } on FormatException {
      throw DataParsingFailure('Error parsing data');
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }
}
