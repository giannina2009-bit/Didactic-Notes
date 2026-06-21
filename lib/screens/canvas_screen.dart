import 'package:flutter/material.dart';

class CanvasScreen extends StatefulWidget {
  const CanvasScreen({Key? key}) : super(key: key);

  @override
  State<CanvasScreen> createState() => _CanvasScreenState();
}

class _CanvasScreenState extends State<CanvasScreen> {
  List<List<Offset>> _capaApuntes = [];
  List<List<Offset>> _capaDibujos = [];
  int _capaActiva = 1; 
  double _grosorPincel = 3.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nota Inteligente - Capa: ${_capaActiva == 1 ? "Apuntes" : "Dibujos"}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.layers),
            onPressed: () => _mostrarSelectorCapas(context),
          ),
          IconButton(
            icon: const Icon(Icons.auto_awesome),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('✨ IA procesando trazo a tipografía o dibujo perfecto...')),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(color: const Color(0xFF1E1E1E)), // Fondo del lienzo
          
          // Capa de Dibujos debajo
          GestureDetector(
            onPanUpdate: _capaActiva == 2 ? (details) => _dibujar(details, _capaDibujos) : null,
            onPanEnd: _capaActiva == 2 ? (_) => setState(() => _capaDibujos.add([])) : null,
            child: CustomPaint(
              painter: DrawingPainter(trazos: _capaDibujos, color: Colors.tealAccent, grosor: _grosorPincel),
              child: Container(),
            ),
          ),

          // Capa de Apuntes encima
          GestureDetector(
            onPanUpdate: _capaActiva == 1 ? (details) => _dibujar(details, _capaApuntes) : null,
            onPanEnd: _capaActiva == 1 ? (_) => setState(() => _capaApuntes.add([])) : null,
            child: CustomPaint(
              painter: DrawingPainter(trazos: _capaApuntes, color: Colors.white, grosor: _grosorPincel),
              child: Container(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(icon: const Icon(Icons.edit, color: Colors.blueAccent), onPressed: () => setState(() => _grosorPincel = 3.0)),
            IconButton(icon: const Icon(Icons.border_color, color: Colors.yellow), onPressed: () => setState(() => _grosorPincel = 12.0)),
            IconButton(icon: const Icon(Icons.cleaning_services), onPressed: () => setState(() { _capaApuntes.clear(); _capaDibujos.clear(); })),
          ],
        ),
      ),
    );
  }

  void _dibujar(DragUpdateDetails details, List<List<Offset>> capa) {
    RenderBox renderBox = context.findRenderObject() as RenderBox;
    Offset localPosition = renderBox.globalToLocal(details.globalPosition);
    setState(() {
      if (capa.isEmpty) capa.add([]);
      capa.last.add(localPosition);
    });
  }

  void _mostrarSelectorCapas(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Capas de la Nota'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.edit, color: _capaActiva == 1 ? Colors.blue : Colors.grey),
              title: const Text('Capa 2: Apuntes de Texto'),
              onTap: () { setState(() => _capaActiva = 1); Navigator.pop(context); },
            ),
            ListTile(
              leading: Icon(Icons.brush, color: _capaActiva == 2 ? Colors.blue : Colors.grey),
              title: const Text('Capa 1: Esquemas y Dibujos'),
              onTap: () { setState(() => _capaActiva = 2); Navigator.pop(context); },
            ),
          ],
        ),
      ),
    );
  }
}

class DrawingPainter extends CustomPainter {
  final List<List<Offset>> trazos;
  final Color color;
  final double grosor;
  DrawingPainter({required this.trazos, required this.color, required this.grosor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..strokeWidth = grosor;

    for (final trazo in trazos) {
      for (int i = 0; i < trazo.length - 1; i++) {
        if (trazo[i] != Offset.zero && trazo[i + 1] != Offset.zero) {
          canvas.drawLine(trazo[i], trazo[i + 1], paint);
        }
      }
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}