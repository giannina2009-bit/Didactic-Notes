import 'package:flutter/material.dart';
import 'canvas_screen.dart';
import 'estudio_screen.dart';

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({Key? key}) : super(key: key);

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _indiceActual = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pantallas = [
      const Center(child: Text('📂 Tus Carpetas de Medicina (Fase 1)', style: TextStyle(fontSize: 18))),
      const Center(child: Text('📅 Tus Entregas y Calendario (Fase 4)', style: TextStyle(fontSize: 18))),
      const EstudioScreen(), // ¡CONECTADO!
      const Center(child: Text('🦴 Atlas Anatómico 3D (Fase 5)', style: TextStyle(fontSize: 18))),
      const Center(child: Text('🎙️ Transcripción de Clases (Fase 7)', style: TextStyle(fontSize: 18))),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Didactic Notes', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _pantallas[_indiceActual],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          _mostrarMenuFloate(context);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceActual,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _indiceActual = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.folder), label: 'Notas'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Calendario'),
          BottomNavigationBarItem(icon: Icon(Icons.psychology), label: 'Estudio'),
          BottomNavigationBarItem(icon: Icon(Icons.accessibility_new), label: 'Atlas'),
          BottomNavigationBarItem(icon: Icon(Icons.mic), label: 'Grabadora'),
        ],
      ),
    );
  }

  void _mostrarMenuFloate(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.folder, color: Colors.amber),
              title: const Text('Nueva Carpeta'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.blue),
              title: const Text('Nueva Nota (Lienzo S-Pen)'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const CanvasScreen())); // ¡CONECTADO!
              },
            ),
          ],
        );
      },
    );
  }
}