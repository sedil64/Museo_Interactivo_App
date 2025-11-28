import 'package:flutter/material.dart';
import 'app_router.dart';

void main() {
  runApp(const MuseoApp());
}

class MuseoApp extends StatelessWidget {
  const MuseoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Museo Interactivo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}
