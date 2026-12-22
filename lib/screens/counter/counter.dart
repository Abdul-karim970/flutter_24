import 'package:flutter/material.dart';
import 'package:flutter_24/screens/home/bloc/home_bloc.dart';
import 'package:flutter_24/screens/home/bloc/home_events.dart';
import 'package:flutter_24/screens/home/bloc/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Counter extends StatelessWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
              return Text('${state.count}');
            },
          ),
          ElevatedButton(
            onPressed: () {
              context.read<CounterBloc>().add(Increment(20));
            },
            child: Text('Increment'),
          ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: () {
            context.read<CounterBloc>().add(Decrement(10));
          }, child: Text('Decrement')),
          SizedBox(height: 20),
          ElevatedButton(onPressed: () {
            context.read<CounterBloc>().add(Reset(00));
          }, child: Text('Reset')),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
