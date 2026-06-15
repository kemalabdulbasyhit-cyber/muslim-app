import '../../../../core/errors/failures.dart';
import '../../data/datasources/doa_remote_datasource.dart';
import '../../data/models/doa_model.dart';
import '../../domain/repositories/doa_repository.dart';

class DoaRepositoryImpl implements DoaRepository {
  final DoaRemoteDataSource remoteDataSource;

  DoaRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<DoaModel>> getDoaList() async {
    try {
      return await remoteDataSource.getDoaList();
    } on Failure {
      rethrow;
    } catch (e) {
      throw UnknownFailure('$e');
    }
  }
}
