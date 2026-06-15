import '../../data/models/doa_model.dart';
import '../repositories/doa_repository.dart';

class GetDoaList {
  final DoaRepository repository;
  GetDoaList(this.repository);

  Future<List<DoaModel>> call() => repository.getDoaList();
}
