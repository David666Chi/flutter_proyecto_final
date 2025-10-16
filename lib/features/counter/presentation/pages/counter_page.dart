import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyecto_flutter/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:proyecto_flutter/features/counter/presentation/widgets/custom_floating_action_button.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const CounterView();
  }
}

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Cubit'),
      ),
      body: BlocBuilder<CounterCubit, CounterState>(
        builder: (context, state) {
          if (state is CounterInitial || state is CounterLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CounterError) {
            return Center(child: Text(state.message));
          }
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  '${state.count}',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  state.count == 1 ? 'click' : 'clicks',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomFloatingActionButton(
            onPressed: () => context.read<CounterCubit>().decrement(),
            iconData: Icons.remove,
          ),
          const SizedBox(width: 10),
          CustomFloatingActionButton(
            onPressed: () => context.read<CounterCubit>().reset(),
            iconData: Icons.refresh,
          ),
          const SizedBox(width: 10),
          CustomFloatingActionButton(
            onPressed: () => context.read<CounterCubit>().increment(),
            iconData: Icons.add,
          ),
        ],
      ),
    );
  }
}