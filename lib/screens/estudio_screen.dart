import 'package:flutter/material.dart';

class EstudioScreen extends StatefulWidget {
  const EstudioScreen({Key? key}) : super(key: key);

  @override
  State<EstudioScreen> createState() => _EstudioScreenState();
}

class _EstudioScreenState extends State<EstudioScreen> {
  final List<Map<String, String>> _chatAlumno = [
    {'rol': 'alumno', 'mensaje': '¡Hola Profe! ¿Me puedes explicar el sistema cardiovascular de forma sencilla?'}
  ];
  final TextEditingController _textController = TextEditingController();

  void _explicar() {
    if (_textController.text.trim().isEmpty) return;
    setState(() {
      _chatAlumno.add({'rol': 'profesor', 'mensaje': _textController.text});
      _textController.clear();
      _chatAlumno.add({'rol': 'alumno', 'mensaje': 'Mmm ya veo... pero ¿por qué las arterias llevan oxígeno y las venas no? No me quedó claro.'});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Card(
            color: Colors.blueGrey.withOpacity(0.2),
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('25:00', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  Text('⏱️ Temporizador de Enfoque Activo', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('🎓 Alumno Virtual (Método Feynman)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              color: Colors.black12,
              child: ListView.builder(
                itemCount: _chatAlumno.length,
                itemBuilder: (context, index) {
                  final msg = _chatAlumno[index];
                  bool esAlumno = msg['rol'] == 'alumno';
                  return Align(
                    alignment: esAlumno ? Alignment.centerLeft : Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.all(6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: esAlumno ? Colors.teal.shade700 : Colors.blue.shade700,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(msg['mensaje']!),
                    ),
                  );
                },
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: const InputDecoration(hintText: 'Escribe tu explicación aquí...'),
                ),
              ),
              IconButton(icon: const Icon(Icons.send, color: Colors.blueAccent), onPressed: _explicar),
            ],
          )
        ],
      ),
    );
  }
}