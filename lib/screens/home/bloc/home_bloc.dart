import 'package:flutter_24/screens/home/bloc/home_events.dart'
    show Decrement, HomeEvents, Increment;
import 'package:flutter_24/screens/home/bloc/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<HomeEvents, CounterState> {
  CounterBloc() : super(InitialState(0)) {
    on<HomeEvents>((event, emit) {
      if (event is Increment) {
        state.count += 1;
      } else if (event is Decrement) {
        state.count -= 1;
      } else {
        state.count = 0;
      }
    });
  }
}
