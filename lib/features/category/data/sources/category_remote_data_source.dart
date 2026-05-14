import 'dart:convert';
import 'dart:io';
import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/api/end_points.dart';
import 'package:gyanswipe_mobile/core/error/failures.dart';
import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/category/data/models/content_category.dart';

class CategoryRemoteDataSource {
  final ApiClient apiClient;
  CategoryRemoteDataSource(this.apiClient);

  Future<PaginatedResponse<ContentCategory>> fetchCategories({
    int page = 1,
    required String deviceId,
  }) async {
    try {
      final endpoint = '${EndPoints.categories}?page=$page&device_id=$deviceId';
      final response = await apiClient.get(endpoint);
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return PaginatedResponse<ContentCategory>.fromJson(
          json,
          (item) => ContentCategory.fromJson(item),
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
