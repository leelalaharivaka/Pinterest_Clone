import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../home/data/models/photo_model.dart';
import '../../../home/data/models/photo_model.dart'; // Intentionally reusing the model as the structure is same

abstract class SearchRepository {
  Future<List<Photo>> searchPhotos({required String query, int page = 1});
}

class SearchRepositoryImpl implements SearchRepository {
  final Dio _dio;

  SearchRepositoryImpl(this._dio);

  @override
  Future<List<Photo>> searchPhotos({required String query, int page = 1}) async {
    try {
      final response = await _dio.get(
        '/search',
        queryParameters: {
          'query': query,
          'page': page,
          'per_page': ApiConstants.perPage,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> photosJson = response.data['photos'];
        return photosJson.map((json) => Photo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search photos');
      }
    } catch (e) {
      throw Exception('Error searching photos: $e');
    }
  }
}
