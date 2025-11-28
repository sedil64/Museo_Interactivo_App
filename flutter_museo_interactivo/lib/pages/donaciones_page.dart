import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DonacionesPage extends StatefulWidget {
  const DonacionesPage({super.key});

  @override
  State<DonacionesPage> createState() => _DonacionesPageState();
}

class _DonacionesPageState extends State<DonacionesPage> {
  final List<Map<String, dynamic>> donaciones = [];
  String sala = '';
  String montoTexto = '';
  String totalTexto = '';

  void agregarDonacion() {
    final monto = double.tryParse(montoTexto) ?? 0;

    if (monto <= 0 || sala.isEmpty) return;

    setState(() {
      donaciones.add({'sala': sala, 'monto': monto});
      sala = '';
      montoTexto = '';
    });
  }

  void calcularTotal() {
    double total = 0;

    for (var d in donaciones) {
      total += d['monto'];
    }

    setState(() {
      totalTexto = 'Total donado: \$${total.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Donaciones'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(labelText: 'Sala'),
              onChanged: (value) => sala = value,
            ),

            TextField(
              decoration: const InputDecoration(labelText: 'Monto'),
              keyboardType: TextInputType.number,
              onChanged: (value) => montoTexto = value,
            ),

            ElevatedButton(
              onPressed: agregarDonacion,
              child: const Text('Agregar donación'),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: donaciones.length,
                itemBuilder: (_, i) {
                  final d = donaciones[i];
                  return ListTile(
                    title: Text(d['sala']),
                    trailing: Text('\$${d['monto']}'),
                  );
                },
              ),
            ),

            ElevatedButton(
              onPressed: calcularTotal,
              child: const Text('Calcular'),
            ),

            Text(totalTexto),
          ],
        ),
      ),
    );
  }
}
