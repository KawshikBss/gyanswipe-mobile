import 'dart:convert';
import 'dart:io';

import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/api/end_points.dart';
import 'package:gyanswipe_mobile/core/error/failures.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';

class ContentRemoteDataSource {
  final ApiClient apiClient;

  ContentRemoteDataSource(this.apiClient);

  Future<Content> getContent(String id, String deviceId) async {
    try {
      final endpoint = '${EndPoints.contents}/$id';
      final response = await apiClient.get(endpoint, {'device_id': deviceId});
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return Content.fromJson(json);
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
