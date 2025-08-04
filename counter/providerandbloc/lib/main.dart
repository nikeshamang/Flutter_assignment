import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// -------- PROVIDER SETUP --------
class CounterProvider with ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }
}

// -------- BLOC SETUP --------
abstract class CounterEvent {}

class IncrementEvent extends CounterEvent {}

class DecrementEvent extends CounterEvent {}

class CounterBloc extends Bloc<CounterEvent, int> {
  CounterBloc() : super(0) {
    on<IncrementEvent>((event, emit) => emit(state + 1));
    on<DecrementEvent>((event, emit) => emit(state - 1));
  }
}

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        Provider(create: (_) => CounterBloc()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool showProvider = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       debugShowCheckedModeBanner: false,
      title: 'Provider & BLoC Counter',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Provider vs BLoC'),
          actions: [
            Switch(
              value: showProvider,
              onChanged: (val) {
                setState(() {
                  showProvider = val;
                });
              },
            )
          ],
        ),
        body: showProvider ? const ProviderCounter() : const BlocCounter(),
      ),
    );
  }
}

// -------- PROVIDER COUNTER WIDGET --------
class ProviderCounter extends StatelessWidget {
  const ProviderCounter({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterProvider>();

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Provider Counter', style: TextStyle(fontSize: 24)),
          const SizedBox(height: 20),
          Text('${counter.count}', style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                heroTag: 'prov-decrement',
                onPressed: counter.decrement,
                child: const Icon(Icons.remove),
              ),
              const SizedBox(width: 20),
              FloatingActionButton(
                heroTag: 'prov-increment',
                onPressed: counter.increment,
                child: const Icon(Icons.add),
              ),
            ],
          )
        ],
      ),
    );
  }
}

// -------- BLOC COUNTER WIDGET --------
class BlocCounter extends StatelessWidget {
  const BlocCounter({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = Provider.of<CounterBloc>(context);

    return BlocBuilder<CounterBloc, int>(
      bloc: bloc,
      builder: (context, count) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('BLoC Counter', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 20),
              Text('$count', style: const TextStyle(fontSize: 48)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                    heroTag: 'bloc-decrement',
                    onPressed: () => bloc.add(DecrementEvent()),
                    child: const Icon(Icons.remove),
                  ),
                  const SizedBox(width: 20),
                  FloatingActionButton(
                    heroTag: 'bloc-increment',
                    onPressed: () => bloc.add(IncrementEvent()),
                    child: const Icon(Icons.add),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}
