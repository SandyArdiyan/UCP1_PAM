part of 'order_bloc.dart';

abstract class cuacaState extends Equatable {
  @override
  List<Object> get props => [];
}

class cuacaInitial extends cuacaState {}

class cuacaLoading extends cuacaState {}

class cuacaSuccess extends cuacaState {
  final String CuacaHariIni;
  final String PrediksiPerJam;
  final int GantiKota;
  final int JamBerapa;

  cuacaSuccess({
    required this.CuacaHariIni,
    required this.PrediksiPerJam,
    required this.GantiKota,
    required this.JamBerapa,
  });

  @override
  List<Object> get props => [CuacaHariIni, PrediksiPerJam, GantiKota, JamBerapa, ];
}

class cuacaError extends cuacaState {
  final String message;
  cuacaError({required this.message});

  @override
  List<Object> get props => [message];
}