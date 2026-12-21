abstract class CounterState{
  int count;
  CounterState(this.count);
}
class InitialState extends CounterState {
  InitialState(super.count);
}
class ValueState extends CounterState {
  ValueState(super.count);
}
