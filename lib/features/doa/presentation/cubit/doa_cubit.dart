import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/get_doa_list.dart';
import 'doa_state.dart';

class DoaCubit extends Cubit<DoaState> {
  final GetDoaList _getDoaList;

  DoaCubit({required GetDoaList getDoaList})
      : _getDoaList = getDoaList,
        super(DoaInitial());

  Future<void> loadDoa() async {
    emit(DoaLoading());
    try {
      final list = await _getDoaList();
      emit(DoaLoaded(doaList: list, filteredList: list));
    } on Failure catch (f) {
      emit(DoaError(f.message));
    } catch (e) {
      emit(DoaError('Terjadi kesalahan: $e'));
    }
  }

  void search(String query) {
    final current = state;
    if (current is DoaLoaded) {
      final q = query.toLowerCase().trim();
      final filtered = q.isEmpty
          ? current.doaList
          : current.doaList
              .where((d) =>
                  d.doa.toLowerCase().contains(q) ||
                  d.artinya.toLowerCase().contains(q))
              .toList();
      emit(DoaLoaded(
        doaList: current.doaList,
        filteredList: filtered,
        query: query,
      ));
    }
  }
}
