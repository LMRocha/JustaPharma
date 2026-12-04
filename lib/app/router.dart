import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/home/presentation/home_screen.dart';

/// Configuração de rotas do app usando GoRouter.
/// Rotas: /login (inicial) e /home.
/// Home recebe UserModel via `extra` para exibir saudação.
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) {
          final extra = state.extra;
          String primeiroNome = 'Usuário';
          if (extra is Map && extra.containsKey('primeiroNome')) {
            primeiroNome = extra['primeiroNome'] as String;
          } else if (extra is String) {
            primeiroNome = extra;
          }
          return HomeScreen(primeiroNome: primeiroNome);
        },
      ),
    ],
    // Redirect para /login se não autenticado (futuro guard de auth)
    redirect: (context, state) {
      // Por enquanto, sem guard de autenticação.
      // Futuro: verificar AuthProvider e redirecionar para /login se não autenticado.
      return null;
    },
    // Error page para rotas não encontradas
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Página não encontrada',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              state.error?.toString() ?? 'Rota desconhecida',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    ),
  );
}

/// Helper para extrair primeiroNome do extra do GoRouter de forma segura.
/// Retorna o primeiroNome ou 'Usuário' como fallback.
String getUserPrimeiroNome(BuildContext context) {
  final state = GoRouterState.of(context);
  final extra = state.extra;
  if (extra is Map && extra.containsKey('primeiroNome')) {
    return extra['primeiroNome'] as String;
  }
  if (extra is String) {
    return extra;
  }
  return 'Usuário';
}