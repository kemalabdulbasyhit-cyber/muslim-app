import 'package:equatable/equatable.dart';
import '../../data/models/surah_model.dart';

abstract class QuranState extends Equatable {
  const QuranState();
  @override
  List<Object?> get props => [];
}

class QuranInitial extends QuranState {}

class QuranLoading extends QuranState {}

class SurahListLoaded extends QuranState {
  final List<SurahModel> surahList;
  const SurahListLoaded(this.surahList);
  @override
  List<Object?> get props => [surahList];
}

class SurahDetailLoading extends QuranState {}

class SurahDetailLoaded extends QuranState {
  final SurahDetailModel detail;
  const SurahDetailLoaded(this.detail);
  @override
  List<Object?> get props => [detail];
}

class QuranError extends QuranState {
  final String message;
  const QuranError(this.message);
  @override
  List<Object?> get props => [message];
}
