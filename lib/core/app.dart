import 'package:flutter/material.dart';
import '../features/translation/presentation/translation_screen.dart';

class LinguaOffApp extends StatelessWidget {
  const LinguaOffApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LinguaOff',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TranslationScreen(),
    );
  }
}
