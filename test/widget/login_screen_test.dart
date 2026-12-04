import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart'
    show GoRouter, GoRoute;
import 'package:mocktail/mocktail.dart';
import 'package:justapharma/features/auth/data/auth_repository.dart';
import 'package:justapharma/features/auth/data/user_model.dart';
import 'package:justapharma/features/auth/data/auth_exception.dart';
import 'package:justapharma/features/auth/presentation/login_screen.dart';
import 'package:justapharma/features/auth/presentation/auth_provider.dart';
import 'package:justapharma/core/theme/app_theme.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

Widget createTestWidget({
  required MockAuthRepository mockRepository,
  GoRouter? router,
}) {
  final testRouter = router ??
      GoRouter(
        routes: [
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: '/home',
            builder: (context, state) => const Scaffold(
              body: Center(child: Text('Home')),
            ),
          ),
        ],
        initialLocation: '/login',
      );

  return ProviderScope(
    overrides: [
      authRepositoryProvider.overrideWithValue(mockRepository),
    ],
    child: MaterialApp.router(
      theme: AppTheme.light(),
      routerConfig: testRouter,
    ),
  );
}

void main() {
  group('LoginScreen', () {
    late MockAuthRepository mockRepository;

    setUp(() {
      mockRepository = MockAuthRepository();
    });

    testWidgets('renders all 4 elements: usuario, senha, button, link', (tester) async {
      await tester.pumpWidget(createTestWidget(mockRepository: mockRepository));
      await tester.pumpAndSettle();

      expect(find.byType(TextFormField).at(0), findsOneWidget);
      expect(find.byType(TextFormField).at(1), findsOneWidget);
      expect(find.text('Log In'), findsOneWidget);
      expect(find.text('Esqueci minha senha'), findsOneWidget);
    });

    testWidgets('shows error for empty usuario on submit', (tester) async {
      await tester.pumpWidget(createTestWidget(mockRepository: mockRepository));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      expect(find.text('Usuário é obrigatório'), findsOneWidget);
    });

    testWidgets('shows error for empty senha on submit', (tester) async {
      await tester.pumpWidget(createTestWidget(mockRepository: mockRepository));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'dev');
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      expect(find.text('Senha é obrigatória'), findsOneWidget);
    });

    testWidgets('shows error for invalid credentials', (tester) async {
      when(() => mockRepository.validate('dev', 'wrong'))
          .thenThrow(const InvalidCredentials());

      await tester.pumpWidget(createTestWidget(mockRepository: mockRepository));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'dev');
      await tester.enterText(find.byType(TextFormField).at(1), 'wrong');
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      expect(find.text('Usuário ou senha inválidos'), findsOneWidget);
    });

    testWidgets('navigates to /home on valid credentials', (tester) async {
      final user = UserModel(
        usuario: 'dev',
        senha: '123456',
        primeiroNome: 'Desenvolvedor',
      );

      when(() => mockRepository.validate('dev', '123456'))
          .thenAnswer((_) async => user);

      final testRouter = GoRouter(
        routes: [
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: '/home',
            builder: (context, state) => const Scaffold(
              body: Center(child: Text('Home')),
            ),
          ),
        ],
        initialLocation: '/login',
      );

      await tester.pumpWidget(createTestWidget(
        mockRepository: mockRepository,
        router: testRouter,
      ));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'dev');
      await tester.enterText(find.byType(TextFormField).at(1), '123456');
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      expect(testRouter.routerDelegate.currentConfiguration.uri.toString(), contains('/home'));
    });

    testWidgets('link "Esqueci minha senha" does not navigate', (tester) async {
      final testRouter = GoRouter(
        routes: [
          GoRoute(
            path: '/login',
            builder: (context, state) => const LoginScreen(),
          ),
        ],
        initialLocation: '/login',
      );

      await tester.pumpWidget(createTestWidget(
        mockRepository: mockRepository,
        router: testRouter,
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Esqueci minha senha'));
      await tester.pumpAndSettle();

      expect(testRouter.routerDelegate.currentConfiguration.uri.toString(), contains('/login'));
    });

    testWidgets('password visibility toggle works', (tester) async {
      await tester.pumpWidget(createTestWidget(mockRepository: mockRepository));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.visibility_off));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.visibility), findsOneWidget);
    });
  });
}