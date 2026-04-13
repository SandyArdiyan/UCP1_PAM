part of 'order_bloc.dart';

abstract class cuacaEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class cuacaSubmitted extends cuacaEvent {
  final String CuacaHariIni;
  final String PrediksiPerJam;
  final int GantiKota;
  final int JamBerapa;

  cuacaSubmitted({
    required this.CuacaHariIni,
    required this.PrediksiPerJam,
    required this.GantiKota,
    required this.JamBerapa,
  });

  @override
  List<Object?> get props => [CuacaHariIni, PrediksiPerJam, GantiKota, JamBerapa];
}

class cuacaReset extends cuacaEvent {}