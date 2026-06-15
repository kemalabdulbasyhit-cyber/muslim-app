import 'package:dio/dio.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../models/jadwal_sholat_model.dart';

abstract class SholatRemoteDataSource {
  Future<SholatResponseModel> getJadwalSholat({
    required String kotaId,
    required int year,
    required int month,
  });
}

class SholatRemoteDataSourceImpl implements SholatRemoteDataSource {
  final Dio _dio;

  SholatRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  @override
  Future<SholatResponseModel> getJadwalSholat({
    required String kotaId,
    required int year,
    required int month,
  }) async {
    try {
      final response = await _dio.get('/sholat/jadwal/$kotaId/$year/$month');
      return SholatResponseModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw handleDioException(e);
    } catch (e) {
      throw UnknownFailure('Gagal memuat jadwal sholat: $e');
    }
  }
}
