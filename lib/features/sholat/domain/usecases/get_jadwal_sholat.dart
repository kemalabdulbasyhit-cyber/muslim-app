import '../../data/models/jadwal_sholat_model.dart';
import '../repositories/sholat_repository.dart';

class GetJadwalSholat {
  final SholatRepository repository;
  GetJadwalSholat(this.repository);

  Future<List<JadwalSholatModel>> call({
    required String kotaId,
    required int year,
    required int month,
  }) =>
      repository.getJadwalSholat(kotaId: kotaId, year: year, month: month);
}
