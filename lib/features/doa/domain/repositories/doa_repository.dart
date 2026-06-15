import '../../data/models/doa_model.dart';

abstract class DoaRepository {
  Future<List<DoaModel>> getDoaList();
}
