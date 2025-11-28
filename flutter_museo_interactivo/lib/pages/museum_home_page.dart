import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MuseumHomePage extends StatelessWidget {
  const MuseumHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Museo Interactivo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            Text(
              'Bienvenido al Museo Interactivo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            _Boton(texto: 'Salas y exposiciones', ruta: '/salas'),
            SizedBox(height: 10),
            _Boton(texto: 'Plan de visita', ruta: '/plan'),
            SizedBox(height: 10),
            _Boton(texto: 'Tienda de recuerdos', ruta: '/tienda'),
            SizedBox(height: 10),
            _Boton(texto: 'Donaciones por sala', ruta: '/donaciones'),
          ],
        ),
      ),
    );
  }
}

class _Boton extends StatelessWidget {
  final String texto;
  final String ruta;

  const _Boton({required this.texto, required this.ruta});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => context.go(ruta),
      child: Text(texto),
    );
  }
}
