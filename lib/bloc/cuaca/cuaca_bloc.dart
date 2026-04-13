import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'cuaca_event.dart';
part 'cuaca_state.dart';

class cuacaBloc extends Bloc<CuacaEvent, cuacaState> {
  cuacaBloc() : super(cuacaInitial()) {
    on<CuacaSubmitted>(_oncuacaSubmitted);
    on<CuacaReset>(_oncuacaReset);
  }

  Future<void> _oncuacaSubmitted(
    cuacaSubmitted event,
    Emitter<cuacaState> emit
  ) async {
    emit(cuacaLoading());
    await Future.delayed(const Duration(milliseconds: 500));

    final int totalHarga = (event.jumlahMakanan * 32000) + (event.jumlahMinuman * 5000);

    emit(cuacaSuccess(
      CuacaHariIni: event.CuacaHariIni,
      PrediksiPerJam: event.PrediksiPerJam,
      GantiKota: event.GantiKota,
      jumlahMinuman: event.jumlahMinuman,
      totalHarga: totalHarga,
    ));
  }

  void _oncuacaReset(
    cuacaReset event, Emitter<cuacaState> emit
  ) {
    emit(cuacaInitial());
  }
}