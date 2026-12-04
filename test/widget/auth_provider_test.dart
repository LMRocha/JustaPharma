import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:justapharma/features/auth/data/auth_repository.dart';
import 'package:justapharma/features/auth/data/user_model.dart';
import 'package:justapharma/features/auth/data/auth_exception.dart';
import 'package:justapharma/features/auth/presentation/auth_provider.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  group('AuthNotifier', () {
    late MockAuthRepository mockRepository;
    late ProviderContainer container;

    setUp(() {
      mockRepository = MockAuthRepository();
      container = ProviderContainer(
        overrides: [authRepositoryProvider.overrideWithValue(mockRepository)],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state is AuthIdle', () {
      final state = container.read(authProvider);
      expect(state, isA<AuthIdle>());
    });

    test(
      'should transition idle -> loading -> authenticated on valid credentials',
      () async {
        final user = UserModel(
          usuario: 'dev',
          senha: '123456',
          primeiroNome: 'Desenvolvedor',
        );

        when(
          () => mockRepository.validate('dev', '123456'),
        ).thenAnswer((_) async => user);

        final notifier = container.read(authProvider.notifier);
        await notifier.login('dev', '123456');

        final state = container.read(authProvider);
        expect(state, isA<AuthAuthenticated>());
        expect((state as AuthAuthenticated).user, equals(user));
      },
    );

    test(
      'should transition idle -> loading -> error on invalid credentials',
      () async {
        when(
          () => mockRepository.validate('dev', 'wrong'),
        ).thenThrow(const InvalidCredentials());

        final notifier = container.read(authProvider.notifier);
        await notifier.login('dev', 'wrong');

        final state = container.read(authProvider);
        expect(state, isA<AuthError>());
        expect((state as AuthError).message, 'Usuário ou senha inválidos');
      },
    );

    test(
      'should return error immediately for empty usuario without calling repository',
      () async {
        final notifier = container.read(authProvider.notifier);
        await notifier.login('', 'password');

        final state = container.read(authProvider);
        expect(state, isA<AuthError>());
        expect((state as AuthError).message, 'Usuário é obrigatório');
        verifyNever(() => mockRepository.validate(any(), any()));
      },
    );

    test(
      'should return error immediately for empty senha without calling repository',
      () async {
        final notifier = container.read(authProvider.notifier);
        await notifier.login('dev', '');

        final state = container.read(authProvider);
        expect(state, isA<AuthError>());
        expect((state as AuthError).message, 'Senha é obrigatória');
        verifyNever(() => mockRepository.validate(any(), any()));
      },
    );

    test('should return error for whitespace-only usuario', () async {
      final notifier = container.read(authProvider.notifier);
      await notifier.login('   ', 'password');

      final state = container.read(authProvider);
      expect(state, isA<AuthError>());
      expect((state as AuthError).message, 'Usuário é obrigatório');
    });

    test('should return error on UserNotFound exception', () async {
      when(
        () => mockRepository.validate('unknown', 'password'),
      ).thenThrow(const UserNotFound());

      final notifier = container.read(authProvider.notifier);
      await notifier.login('unknown', 'password');

      final state = container.read(authProvider);
      expect(state, isA<AuthError>());
      expect((state as AuthError).message, 'Usuário não encontrado');
    });

    test('should return error on JsonParseError exception', () async {
      when(
        () => mockRepository.validate('dev', '123456'),
      ).thenThrow(const JsonParseError('malformed'));

      final notifier = container.read(authProvider.notifier);
      await notifier.login('dev', '123456');

      final state = container.read(authProvider);
      expect(state, isA<AuthError>());
      expect(
        (state as AuthError).message,
        contains('Erro ao ler banco de usuários'),
      );
    });

    test('should return error on unexpected exception', () async {
      when(
        () => mockRepository.validate('dev', '123456'),
      ).thenThrow(Exception('unexpected'));

      final notifier = container.read(authProvider.notifier);
      await notifier.login('dev', '123456');

      final state = container.read(authProvider);
      expect(state, isA<AuthError>());
      expect((state as AuthError).message, contains('Erro inesperado'));
    });

    test('should logout and return to idle', () async {
      final user = UserModel(
        usuario: 'dev',
        senha: '123456',
        primeiroNome: 'Desenvolvedor',
      );

      when(
        () => mockRepository.validate('dev', '123456'),
      ).thenAnswer((_) async => user);

      final notifier = container.read(authProvider.notifier);
      await notifier.login('dev', '123456');
      expect(container.read(authProvider), isA<AuthAuthenticated>());

      notifier.logout();
      expect(container.read(authProvider), isA<AuthIdle>());
    });
  });
}
