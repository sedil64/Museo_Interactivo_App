import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TiendaPage extends StatefulWidget {
  const TiendaPage({super.key});

  @override
  State<TiendaPage> createState() => _TiendaPageState();
}

class _TiendaPageState extends State<TiendaPage> {
  final Map<String, double> productos = {
    'Postal': 2.0,
    'Libro': 10.0,
    'Figura': 15.0,
    'Camiseta': 12.0,
  };

  final Map<String, int> cantidades = {
    'Postal': 0,
    'Libro': 0,
    'Figura': 0,
    'Camiseta': 0,
  };

  String resultado = '';

  void calcularTotal() {
    double total = 0;

    productos.forEach((producto, precio) {
      final cantidad = cantidades[producto] ?? 0;
      total += cantidad * precio;
    });

    setState(() {
      resultado = 'Total a pagar: \$${total.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tienda de recuerdos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: productos.entries.map((producto) {
                  return Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${producto.key} - \$${producto.value.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                      SizedBox(
                        width: 80,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) {
                            cantidades[producto.key] = int.tryParse(value) ?? 0;
                          },
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: calcularTotal,
              child: const Text('Calcular total'),
            ),

            const SizedBox(height: 16),

            Text(
              resultado,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
