//StatelessWidget العداد باستخدام

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MaterialApp(home: CounterPage()));
// }

// class CounterPage extends StatelessWidget {
//   const CounterPage({super.key});

//   final int counter = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Stateless Counter')),
//       body: Center(
//         child: Text('$counter', style: const TextStyle(fontSize: 40)),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//
//         },
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import 'widgets/butttonqualified.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Custom Button')),
        body: Center(
          child: CustomButton(
            text: 'Click Me',
            onPressed: () {
              print('Button Pressed');
            },
          ),
        ),
      ),
    );
  }
}
