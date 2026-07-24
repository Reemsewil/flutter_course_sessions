import 'package:flutter/material.dart';

import 'app_cov.dart';
import 'bottom_shee.dart';
import 'sna.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: snackb());
  }
}
