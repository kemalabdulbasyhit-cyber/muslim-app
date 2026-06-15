import 'package:equatable/equatable.dart';

class DoaModel extends Equatable {
  final String id;
  final String doa;
  final String ayat;
  final String latin;
  final String artinya;

  const DoaModel({
    required this.id,
    required this.doa,
    required this.ayat,
    required this.latin,
    required this.artinya,
  });

  factory DoaModel.fromJson(Map<String, dynamic> json) {
    return DoaModel(
      id: json['id']?.toString() ?? '',
      doa: json['doa'] as String? ?? '',
      ayat: json['ayat'] as String? ?? '',
      latin: json['latin'] as String? ?? '',
      artinya: json['artinya'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [id, doa, ayat, latin, artinya];
}
