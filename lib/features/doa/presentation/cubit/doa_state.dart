import 'package:equatable/equatable.dart';
import '../../data/models/doa_model.dart';

abstract class DoaState extends Equatable {
  const DoaState();
  @override
  List<Object?> get props => [];
}

class DoaInitial extends DoaState {}

class DoaLoading extends DoaState {}

class DoaLoaded extends DoaState {
  final List<DoaModel> doaList;
  final List<DoaModel> filteredList;
  final String query;

  const DoaLoaded({
    required this.doaList,
    required this.filteredList,
    this.query = '',
  });

  @override
  List<Object?> get props => [doaList, filteredList, query];
}

class DoaError extends DoaState {
  final String message;
  const DoaError(this.message);
  @override
  List<Object?> get props => [message];
}
