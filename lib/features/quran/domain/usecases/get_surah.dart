import '../../data/models/surah_model.dart';
import '../repositories/quran_repository.dart';

class GetSurahList {
  final QuranRepository repository;
  GetSurahList(this.repository);

  Future<List<SurahModel>> call() => repository.getSurahList();
}

class GetSurahDetail {
  final QuranRepository repository;
  GetSurahDetail(this.repository);

  Future<SurahDetailModel> call(int nomor) => repository.getSurahDetail(nomor);
}
