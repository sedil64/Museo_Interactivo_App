import 'package:go_router/go_router.dart';

import 'pages/museum_home_page.dart';
import 'pages/salas_page.dart';
import 'pages/plan_visita_page.dart';
import 'pages/tienda_page.dart';
import 'pages/donaciones_page.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const MuseumHomePage()),
    GoRoute(path: '/salas', builder: (_, __) => const SalasPage()),
    GoRoute(path: '/plan', builder: (_, __) => const PlanVisitaPage()),
    GoRoute(path: '/tienda', builder: (_, __) => const TiendaPage()),
    GoRoute(path: '/donaciones', builder: (_, __) => const DonacionesPage()),
  ],
);
