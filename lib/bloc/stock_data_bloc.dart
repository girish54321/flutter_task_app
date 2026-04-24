import 'package:flutter_bloc/flutter_bloc.dart';
part 'stock_data_event.dart';

class CounterBloc extends Bloc<StockDataEvent, int> {
  CounterBloc() : super(0) {
    on<OnDataSaved>((event, emit) {
      emit(state + 1);
    });

    on<CounterDecremented>((event, emit) {
      if (state == 0) {
        return;
      }
      emit(state - 1);
    });
  }
}
