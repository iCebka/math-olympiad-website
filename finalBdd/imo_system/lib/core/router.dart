import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../ui/screens/dashboard_screen.dart';
import '../ui/screens/gestion/ediciones_screen.dart';
import '../ui/screens/gestion/paises_screen.dart';
import '../ui/screens/gestion/participantes_screen.dart';
import '../ui/screens/gestion/puntajes_screen.dart';
import '../ui/screens/login_screen.dart';
import '../ui/screens/reportes/delegaciones_screen.dart';
import '../ui/screens/reportes/premios_screen.dart';
import '../ui/screens/reportes/problemas_screen.dart';
import '../ui/screens/reportes/puntajes_participantes_screen.dart';
import '../ui/screens/reportes/puntajes_report_screen.dart';
import '../ui/screens/reportes/ranking_screen.dart';
import '../ui/screens/reportes/soluciones_screen.dart';

GoRouter buildRouter(AuthProvider auth) {
  return GoRouter(
    refreshListenable: auth,
    initialLocation: '/',
    redirect: (ctx, state) {
      final logged = auth.status == AuthStatus.authenticated;
      final atLogin = state.matchedLocation == '/login';
      if (auth.status == AuthStatus.uninitialized) return null;
      if (!logged && !atLogin) return '/login';
      if (logged && atLogin) return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/', builder: (_, __) => const DashboardScreen()),
      GoRoute(path: '/paises', builder: (_, __) => const PaisesScreen()),
      GoRoute(path: '/ediciones', builder: (_, __) => const EdicionesScreen()),
      GoRoute(path: '/participantes', builder: (_, __) => const ParticipantesScreen()),
      GoRoute(path: '/puntajes', builder: (_, __) => const PuntajesScreen()),
      GoRoute(path: '/reportes/ranking', builder: (_, __) => const RankingScreen()),
      GoRoute(path: '/reportes/puntajes', builder: (_, __) => const PuntajesReportScreen()),
      GoRoute(path: '/reportes/delegaciones', builder: (_, __) => const DelegacionesScreen()),
      GoRoute(path: '/reportes/problemas', builder: (_, __) => const ProblemasScreen()),
      GoRoute(path: '/reportes/soluciones', builder: (_, __) => const SolucionesScreen()),
      GoRoute(path: '/reportes/puntajes-participantes', builder: (_, __) => const PuntajesParticipantesScreen()),
      GoRoute(path: '/reportes/premios', builder: (_, __) => const PremiosScreen()),
    ],
  );
}
