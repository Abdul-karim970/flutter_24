import 'package:flutter_24/screens/home/bloc/home_events.dart'
    show Decrement, HomeEvents, Increment;
import 'package:flutter_24/screens/home/bloc/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<HomeEvents, CounterState> {
  CounterBloc() : super(InitialState(0)) {
    on<HomeEvents>((event, emit) {
      if (event is Increment) {

        emit(ValueState(state.count += event.inputValue));
      } else if (event is Decrement) {
        emit(ValueState(state.count -= event.inputValue));
      } else {
        emit(ValueState(state.count = event.inputValue));
      }
    });
  }
}
