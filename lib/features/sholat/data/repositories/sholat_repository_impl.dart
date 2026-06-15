import '../../../../core/errors/failures.dart';
import '../../data/datasources/sholat_remote_datasource.dart';
import '../../data/models/jadwal_sholat_model.dart';
import '../../domain/repositories/sholat_repository.dart';

class SholatRepositoryImpl implements SholatRepository {
  final SholatRemoteDataSource remoteDataSource;

  SholatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<JadwalSholatModel>> getJadwalSholat({
    required String kotaId,
    required int year,
    required int month,
  }) async {
    try {
      final response = await remoteDataSource.getJadwalSholat(
        kotaId: kotaId,
        year: year,
        month: month,
      );
      if (!response.status) {
        throw const ServerFailure('Data sholat tidak ditemukan untuk kota ini.');
      }
      return response.jadwal;
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure('$e');
    }
  }
}
