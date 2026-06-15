import 'package:equatable/equatable.dart';
import '../../data/models/jadwal_sholat_model.dart';

abstract class SholatState extends Equatable {
  const SholatState();
  @override
  List<Object?> get props => [];
}

class SholatInitial extends SholatState {}

class SholatLoading extends SholatState {}

class SholatLoaded extends SholatState {
  final List<JadwalSholatModel> jadwalList;
  final String kotaId;
  final String kotaName;
  final int year;
  final int month;

  const SholatLoaded({
    required this.jadwalList,
    required this.kotaId,
    required this.kotaName,
    required this.year,
    required this.month,
  });

  JadwalSholatModel? get todayJadwal {
    final today = DateTime.now();
    final todayStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    try {
      return jadwalList.firstWhere((j) => j.tanggal == todayStr);
    } catch (_) {
      return jadwalList.isNotEmpty ? jadwalList.first : null;
    }
  }

  @override
  List<Object?> get props => [jadwalList, kotaId, kotaName, year, month];
}

class SholatError extends SholatState {
  final String message;
  const SholatError(this.message);
  @override
  List<Object?> get props => [message];
}
