import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/components/points.dart';
import 'package:victory/components/turn.dart';
import 'package:victory/providers/turn_provider.dart';
import 'package:victory/models/turn_state.dart';

class VictoryApp extends StatelessWidget {
  const VictoryApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Victory App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const VictoryView(title: 'Victory'),
    );
  }
}

class VictoryView extends ConsumerWidget {
  const VictoryView({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final turnState = ref.watch(turnProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  flex: 3,
                  child: TurnComponent(
                    title: "Turn ${turnState.number}",
                    number: turnState.number,
                    leftIcon: turnState.phase == TurnPhase.top
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_up_outlined,
                    rightIcon: turnState.phase == TurnPhase.bottom
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_down_outlined,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  flex: 7,
                  child: PointsComponent(
                    leftTopText: 'Player 1',
                    leftBottomText: '10',
                    rightTopText: 'Player 2',
                    rightBottomText: '20',
                  ),
                ),
              ],
            ),
            const Text('Current turn phase:'),
            Text(
              'Turn ${turnState.number} - ${turnState.phase == TurnPhase.top ? "Top" : "Bottom"} Phase',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(turnProvider.notifier).togglePhase(),
        tooltip: 'Toggle Phase',
        child: Icon(
          turnState.phase == TurnPhase.top
              ? Icons.keyboard_arrow_down
              : Icons.keyboard_arrow_up,
        ),
      ),
    );
  }
}
