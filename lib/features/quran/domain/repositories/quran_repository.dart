import '../../data/models/surah_model.dart';

abstract class QuranRepository {
  Future<List<SurahModel>> getSurahList();
  Future<SurahDetailModel> getSurahDetail(int nomor);
}
