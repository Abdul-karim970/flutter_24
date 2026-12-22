abstract class HomeEvents {
  int inputValue;
  HomeEvents(this.inputValue);
}

class Increment extends HomeEvents {
  Increment(super.inputValue);
}

class Decrement extends HomeEvents {
  Decrement(super.inputValue);
}

class Reset extends HomeEvents {
  Reset(super.inputValue);
}
