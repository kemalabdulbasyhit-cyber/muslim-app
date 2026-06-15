import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../models/doa_model.dart';

abstract class DoaRemoteDataSource {
  Future<List<DoaModel>> getDoaList();
}

class DoaRemoteDataSourceImpl implements DoaRemoteDataSource {
  final Dio _dio;

  DoaRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  @override
  Future<List<DoaModel>> getDoaList() async {
    try {
      final response = await _dio.get('/api');
      final list = (response.data as List<dynamic>)
          .map((e) => DoaModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return list;
    } on DioException catch (e) {
      throw handleDioException(e);
    } catch (e) {
      throw UnknownFailure('Gagal memuat daftar doa: $e');
    }
  }
}
