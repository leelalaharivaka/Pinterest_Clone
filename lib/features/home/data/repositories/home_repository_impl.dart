import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/photo_model.dart';

abstract class HomeRepository {
  Future<List<Photo>> getCuratedPhotos({int page = 1});
}

class HomeRepositoryImpl implements HomeRepository {
  final Dio _dio;

  HomeRepositoryImpl(this._dio);

  @override
  Future<List<Photo>> getCuratedPhotos({int page = 1}) async {
    try {
      final response = await _dio.get(
        '/curated',
        queryParameters: {
          'page': page,
          'per_page': ApiConstants.perPage,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> photosJson = response.data['photos'];
        return photosJson.map((json) => Photo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load photos');
      }
    } catch (e) {
      throw Exception('Error fetching photos: $e');
    }
  }
}
