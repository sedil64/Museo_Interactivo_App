import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SalasPage extends StatefulWidget {
  const SalasPage({super.key});

  @override
  State<SalasPage> createState() => _SalasPageState();
}

class _SalasPageState extends State<SalasPage> {
  String salaSeleccionada = 'Historia';
  List<String> exposiciones = [];

  void actualizarExposiciones() {
    if (salaSeleccionada == 'Historia') {
      exposiciones = ['Guerreros', 'Civilizaciones', 'Antigüedades'];
    } else if (salaSeleccionada == 'Arte') {
      exposiciones = ['Pinturas', 'Esculturas', 'Murales'];
    } else if (salaSeleccionada == 'Ciencia') {
      exposiciones = ['Planetas', 'Robots', 'Inventos'];
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    actualizarExposiciones();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salas del museo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              height: 300,
              width: 300,
              child: Image.asset('assets/images/museo.jpg', fit: BoxFit.cover),
            ),

            const SizedBox(height: 16),

            DropdownButton<String>(
              value: salaSeleccionada,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 'Historia', child: Text('Historia')),
                DropdownMenuItem(value: 'Arte', child: Text('Arte')),
                DropdownMenuItem(value: 'Ciencia', child: Text('Ciencia')),
              ],
              onChanged: (value) {
                if (value == null) return;
                salaSeleccionada = value;
                actualizarExposiciones();
              },
            ),

            const SizedBox(height: 16),

            if (exposiciones.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Exposiciones:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      for (var expo in exposiciones) Text('- $expo'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
