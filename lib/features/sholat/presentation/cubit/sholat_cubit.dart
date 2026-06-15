import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/get_jadwal_sholat.dart';
import 'sholat_state.dart';

class SholatCubit extends Cubit<SholatState> {
  final GetJadwalSholat _getJadwalSholat;
  final SharedPreferences _prefs;

  SholatCubit({
    required GetJadwalSholat getJadwalSholat,
    required SharedPreferences prefs,
  })  : _getJadwalSholat = getJadwalSholat,
        _prefs = prefs,
        super(SholatInitial());

  String get savedKotaId =>
      _prefs.getString(AppConstants.prefKotaId) ?? AppConstants.defaultKotaId;

  String get savedKotaName =>
      _prefs.getString(AppConstants.prefKotaName) ?? AppConstants.defaultKotaName;

  Future<void> loadJadwal({
    String? kotaId,
    String? kotaName,
    int? year,
    int? month,
  }) async {
    final now = DateTime.now();
    final id = kotaId ?? savedKotaId;
    final name = kotaName ?? savedKotaName;
    final y = year ?? now.year;
    final m = month ?? now.month;

    emit(SholatLoading());

    try {
      final jadwal = await _getJadwalSholat(
        kotaId: id,
        year: y,
        month: m,
      );
      emit(SholatLoaded(
        jadwalList: jadwal,
        kotaId: id,
        kotaName: name,
        year: y,
        month: m,
      ));
    } on Failure catch (f) {
      emit(SholatError(f.message));
    } catch (e) {
      emit(SholatError('Terjadi kesalahan: $e'));
    }
  }

  Future<void> changeKota(String kotaId, String kotaName) async {
    await _prefs.setString(AppConstants.prefKotaId, kotaId);
    await _prefs.setString(AppConstants.prefKotaName, kotaName);
    await loadJadwal(kotaId: kotaId, kotaName: kotaName);
  }
}
