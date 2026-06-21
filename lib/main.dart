import 'package:flutter/material.dart';
import 'screens/pantalla_principal.dart';

void main() {
  runApp(const DidacticNotesApp());
}

class DidacticNotesApp extends StatelessWidget {
  const DidacticNotesApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Didactic Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: Colors.blueAccent,
        colorScheme: const ColorScheme.dark(
          primary: Colors.blueAccent,
          secondary: Colors.tealAccent,
        ),
      ),
      home: const PantallaPrincipal(),
    );
  }
}