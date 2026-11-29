
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;
  int stepSize = 1;

  Color getCounterColor() {
    if (counter <= 5) {
      return Colors.red;
    } else if (counter <= 14) {
      return Colors.black;
    } else {
      return Colors.green;
    }
  }

  void increment() {
    setState(() {
      counter += stepSize;
    });
  }

  void decrement() {
    setState(() {
      counter -= stepSize;

      if (counter < 0) {
        counter = 0;
      }
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Application'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) {
                return ScaleTransition(
                  scale: animation,
                  child: FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                );
              },
              child: Text(
                '$counter',
                key: ValueKey<int>(counter),
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: getCounterColor(),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: increment,
                  child: const Text('Increment'),
                ),

                const SizedBox(width: 20),

                ElevatedButton(
                  onPressed: decrement,
                  child: const Text('Decrement'),
                ),
              ],
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: resetCounter,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 41, 40, 39),
                foregroundColor: Colors.white,
              ),
              child: const Text('Reset'),
            ),

            const SizedBox(height: 30),

            const Text(
              'Select Step Size:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            DropdownButton<int>(
              value: stepSize,
              items: const [
                DropdownMenuItem(value: 1, child: Text('1')),
                DropdownMenuItem(value: 5, child: Text('5')),
                DropdownMenuItem(value: 10, child: Text('10')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    stepSize = value;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
