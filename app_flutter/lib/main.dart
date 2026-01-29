import 'package:flutter/material.dart';
import 'screens/predict_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Predicción Examen IA',
      theme: ThemeData(
        primarySwatch: Colors.indigo, 
        useMaterial3: true,
        // Pequeño estilo global para inputs
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const PredictScreen(),
    );
  }
}