import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PlanVisitaPage extends StatefulWidget {
  const PlanVisitaPage({super.key});

  @override
  State<PlanVisitaPage> createState() => _PlanVisitaPageState();
}

class _PlanVisitaPageState extends State<PlanVisitaPage> {
  List<String> tiempos = ['', '', '', ''];
  String resultado = '';

  void calcularTotal() {
    double total = 0;

    for (var t in tiempos) {
      total += double.tryParse(t) ?? 0;
    }

    String tipo;
    if (total < 60) {
      tipo = 'Visita corta';
    } else if (total < 120) {
      tipo = 'Visita media';
    } else {
      tipo = 'Visita larga';
    }

    setState(() {
      resultado = 'Tiempo total: $total min\n$tipo';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plan de visita'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            for (int i = 0; i < tiempos.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Tiempo sala ${i + 1} (min)',
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    tiempos[i] = value;
                  },
                ),
              ),

            ElevatedButton(
              onPressed: calcularTotal,
              child: const Text('Calcular tiempo total'),
            ),

            const SizedBox(height: 16),
            Text(resultado),
          ],
        ),
      ),
    );
  }
}
