import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/get_surah.dart';
import 'quran_state.dart';

class QuranCubit extends Cubit<QuranState> {
  final GetSurahList _getSurahList;
  final GetSurahDetail _getSurahDetail;

  QuranCubit({
    required GetSurahList getSurahList,
    required GetSurahDetail getSurahDetail,
  })  : _getSurahList = getSurahList,
        _getSurahDetail = getSurahDetail,
        super(QuranInitial());

  Future<void> loadSurahList() async {
    emit(QuranLoading());
    try {
      final list = await _getSurahList();
      emit(SurahListLoaded(list));
    } on Failure catch (f) {
      emit(QuranError(f.message));
    } catch (e) {
      emit(QuranError('Terjadi kesalahan: $e'));
    }
  }

  Future<void> loadSurahDetail(int nomor) async {
    emit(SurahDetailLoading());
    try {
      final detail = await _getSurahDetail(nomor);
      emit(SurahDetailLoaded(detail));
    } on Failure catch (f) {
      emit(QuranError(f.message));
    } catch (e) {
      emit(QuranError('Terjadi kesalahan: $e'));
    }
  }
}
