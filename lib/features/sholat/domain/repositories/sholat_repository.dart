import '../../data/models/jadwal_sholat_model.dart';

abstract class SholatRepository {
  Future<List<JadwalSholatModel>> getJadwalSholat({
    required String kotaId,
    required int year,
    required int month,
  });
}
