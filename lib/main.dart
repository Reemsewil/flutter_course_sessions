import 'package:flutter/material.dart';

import 'rad.dart';
import 'swi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: rad());
  }
}
