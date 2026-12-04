import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart'
    show GoRouter, GoRoute;
import 'package:justapharma/features/home/presentation/home_screen.dart';
import 'package:justapharma/core/theme/app_theme.dart';

Widget createTestWidget({
  required String primeiroNome,
  GoRouter? router,
}) {
  final testRouter = router ??
      GoRouter(
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => HomeScreen(primeiroNome: primeiroNome),
          ),
        ],
        initialLocation: '/home',
      );

  return ProviderScope(
    child: MaterialApp.router(
      theme: AppTheme.light(),
      routerConfig: testRouter,
    ),
  );
}

void main() {
  group('HomeScreen', () {
    testWidgets('renders greeting with primeiroNome', (tester) async {
      await tester.pumpWidget(createTestWidget(primeiroNome: 'Desenvolvedor'));
      await tester.pumpAndSettle();

      expect(find.text('Bem-vindo, Desenvolvedor!'), findsOneWidget);
    });

    testWidgets('renders scanner button with qr_code_scanner icon', (tester) async {
      await tester.pumpWidget(createTestWidget(primeiroNome: 'Teste'));
      await tester.pumpAndSettle();

      expect(find.text('Ler código de barras'), findsOneWidget);
      expect(find.byIcon(Icons.qr_code_scanner), findsOneWidget);
    });

    testWidgets('tap scanner button does not navigate (only logs)', (tester) async {
      final testRouter = GoRouter(
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(primeiroNome: 'Teste'),
          ),
        ],
        initialLocation: '/home',
      );

      await tester.pumpWidget(createTestWidget(
        primeiroNome: 'Teste',
        router: testRouter,
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ler código de barras'));
      await tester.pumpAndSettle();

      expect(testRouter.routerDelegate.currentConfiguration.uri.toString(), contains('/home'));
    });

    testWidgets('displays waving_hand icon', (tester) async {
      await tester.pumpWidget(createTestWidget(primeiroNome: 'Teste'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.waving_hand), findsOneWidget);
    });

    testWidgets('displays subtitle text', (tester) async {
      await tester.pumpWidget(createTestWidget(primeiroNome: 'Teste'));
      await tester.pumpAndSettle();

      expect(
        find.text('Selecione uma opção abaixo para continuar'),
        findsOneWidget,
      );
    });

    testWidgets('app bar shows title "Início"', (tester) async {
      await tester.pumpWidget(createTestWidget(primeiroNome: 'Teste'));
      await tester.pumpAndSettle();

      expect(find.text('Início'), findsOneWidget);
    });
  });
}