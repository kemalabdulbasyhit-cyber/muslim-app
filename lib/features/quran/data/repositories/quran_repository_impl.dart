import '../../../../core/errors/failures.dart';
import '../../data/datasources/quran_remote_datasource.dart';
import '../../data/models/surah_model.dart';
import '../../domain/repositories/quran_repository.dart';

class QuranRepositoryImpl implements QuranRepository {
  final QuranRemoteDataSource remoteDataSource;

  QuranRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SurahModel>> getSurahList() async {
    try {
      return await remoteDataSource.getSurahList();
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure('$e');
    }
  }

  @override
  Future<SurahDetailModel> getSurahDetail(int nomor) async {
    try {
      return await remoteDataSource.getSurahDetail(nomor);
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure('$e');
    }
  }
}
