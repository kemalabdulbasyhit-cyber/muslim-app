import 'package:equatable/equatable.dart';

// ── Surah Model ──────────────────────────────────────────────
class SurahModel extends Equatable {
  final int nomor;
  final String nama;
  final String namaLatin;
  final int jumlahAyat;
  final String tempatTurun;
  final String arti;
  final String deskripsi;
  final AudioSurahModel? audio;

  const SurahModel({
    required this.nomor,
    required this.nama,
    required this.namaLatin,
    required this.jumlahAyat,
    required this.tempatTurun,
    required this.arti,
    required this.deskripsi,
    this.audio,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      nomor: json['nomor'] as int? ?? 0,
      nama: json['nama'] as String? ?? '',
      namaLatin: json['namaLatin'] as String? ?? '',
      jumlahAyat: json['jumlahAyat'] as int? ?? 0,
      tempatTurun: json['tempatTurun'] as String? ?? '',
      arti: json['arti'] as String? ?? '',
      deskripsi: json['deskripsi'] as String? ?? '',
      audio: json['audioFull'] != null
          ? AudioSurahModel.fromJson(json['audioFull'] as Map<String, dynamic>)
          : null,
    );
  }

  @override
  List<Object?> get props =>
      [nomor, nama, namaLatin, jumlahAyat, tempatTurun, arti];
}

// ── Audio Model ──────────────────────────────────────────────
class AudioSurahModel extends Equatable {
  final String? reciter01;
  final String? reciter02;

  const AudioSurahModel({this.reciter01, this.reciter02});

  factory AudioSurahModel.fromJson(Map<String, dynamic> json) {
    return AudioSurahModel(
      reciter01: json['01'] as String?,
      reciter02: json['02'] as String?,
    );
  }

  @override
  List<Object?> get props => [reciter01, reciter02];
}

// ── Ayat Model ───────────────────────────────────────────────
class AyatModel extends Equatable {
  final int nomorAyat;
  final String teksArab;
  final String teksLatin;
  final String teksIndonesia;

  const AyatModel({
    required this.nomorAyat,
    required this.teksArab,
    required this.teksLatin,
    required this.teksIndonesia,
  });

  factory AyatModel.fromJson(Map<String, dynamic> json) {
    return AyatModel(
      nomorAyat: json['nomorAyat'] as int? ?? 0,
      teksArab: json['teksArab'] as String? ?? '',
      teksLatin: json['teksLatin'] as String? ?? '',
      teksIndonesia: json['teksIndonesia'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [nomorAyat, teksArab, teksLatin, teksIndonesia];
}

// ── Surah Detail Model ────────────────────────────────────────
class SurahDetailModel extends Equatable {
  final SurahModel surah;
  final List<AyatModel> ayat;

  const SurahDetailModel({required this.surah, required this.ayat});

  factory SurahDetailModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    final ayatList = (data['ayat'] as List<dynamic>? ?? [])
        .map((e) => AyatModel.fromJson(e as Map<String, dynamic>))
        .toList();
    return SurahDetailModel(
      surah: SurahModel.fromJson(data),
      ayat: ayatList,
    );
  }

  @override
  List<Object?> get props => [surah, ayat];
}
