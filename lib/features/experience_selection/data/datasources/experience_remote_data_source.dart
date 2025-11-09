import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/experience_model.dart';

abstract class ExperienceRemoteDataSource {
  Future<List<ExperienceModel>> getExperiences({bool active = true});
}

class ExperienceRemoteDataSourceImpl implements ExperienceRemoteDataSource {
  final Dio dio;

  ExperienceRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ExperienceModel>> getExperiences({bool active = true}) async {
    try {
      final response = await dio.get(
        ApiEndpoints.getExperiences(active: active),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic> &&
            data['data'] is Map<String, dynamic> &&
            data['data']['experiences'] is List) {
          final experiences = (data['data']['experiences'] as List)
              .map((json) => ExperienceModel.fromJson(json as Map<String, dynamic>))
              .toList();
          return experiences;
        } else {
          throw const ServerException('Invalid response format');
        }
      } else {
        throw ServerException('Failed to load experiences: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw const NetworkException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw const NetworkException('No internet connection');
      } else {
        throw ServerException('Server error: ${e.message}');
      }
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException('Unexpected error: $e');
    }
  }
}

