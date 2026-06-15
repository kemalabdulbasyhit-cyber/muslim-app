import 'package:equatable/equatable.dart';

class JadwalSholatModel extends Equatable {
  final String tanggal;
  final String imsak;
  final String subuh;
  final String terbit;
  final String dhuha;
  final String dzuhur;
  final String ashar;
  final String maghrib;
  final String isya;

  const JadwalSholatModel({
    required this.tanggal,
    required this.imsak,
    required this.subuh,
    required this.terbit,
    required this.dhuha,
    required this.dzuhur,
    required this.ashar,
    required this.maghrib,
    required this.isya,
  });

  factory JadwalSholatModel.fromJson(Map<String, dynamic> json) {
    return JadwalSholatModel(
      tanggal: json['tanggal'] as String? ?? '',
      imsak: json['imsak'] as String? ?? '--:--',
      subuh: json['subuh'] as String? ?? '--:--',
      terbit: json['terbit'] as String? ?? '--:--',
      dhuha: json['dhuha'] as String? ?? '--:--',
      dzuhur: json['dzuhur'] as String? ?? '--:--',
      ashar: json['ashar'] as String? ?? '--:--',
      maghrib: json['maghrib'] as String? ?? '--:--',
      isya: json['isya'] as String? ?? '--:--',
    );
  }

  Map<String, String> get waktuMap => {
        'Imsak': imsak,
        'Subuh': subuh,
        'Terbit': terbit,
        'Dhuha': dhuha,
        'Dzuhur': dzuhur,
        'Ashar': ashar,
        'Maghrib': maghrib,
        'Isya': isya,
      };

  @override
  List<Object?> get props =>
      [tanggal, imsak, subuh, terbit, dhuha, dzuhur, ashar, maghrib, isya];
}

class SholatResponseModel {
  final bool status;
  final List<JadwalSholatModel> jadwal;

  const SholatResponseModel({required this.status, required this.jadwal});

  factory SholatResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    final jadwalList = (data['jadwal'] as List<dynamic>? ?? [])
        .map((e) => JadwalSholatModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return SholatResponseModel(
      status: json['status'] as bool? ?? false,
      jadwal: jadwalList,
    );
  }
}
