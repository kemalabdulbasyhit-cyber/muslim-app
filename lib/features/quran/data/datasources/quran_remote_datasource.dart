import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../models/surah_model.dart';

abstract class QuranRemoteDataSource {
  Future<List<SurahModel>> getSurahList();
  Future<SurahDetailModel> getSurahDetail(int nomor);
}

class QuranRemoteDataSourceImpl implements QuranRemoteDataSource {
  final Dio _dio;

  QuranRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  @override
  Future<List<SurahModel>> getSurahList() async {
    try {
      final response = await _dio.get('/surat');
      final data = response.data as Map<String, dynamic>;
      final list = (data['data'] as List<dynamic>)
          .map((e) => SurahModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return list;
    } on DioException catch (e) {
      throw handleDioException(e);
    } catch (e) {
      throw UnknownFailure('Gagal memuat daftar surah: $e');
    }
  }

  @override
  Future<SurahDetailModel> getSurahDetail(int nomor) async {
    try {
      final response = await _dio.get('/surat/$nomor');
      return SurahDetailModel.fromJson(
          response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw handleDioException(e);
    } catch (e) {
      throw UnknownFailure('Gagal memuat detail surah: $e');
    }
  }
}
