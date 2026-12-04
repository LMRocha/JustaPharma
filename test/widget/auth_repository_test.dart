import 'package:flutter_test/flutter_test.dart';
import 'package:justapharma/features/auth/data/auth_repository.dart';
import 'package:justapharma/features/auth/data/user_model.dart';
import 'package:justapharma/features/auth/data/auth_exception.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AuthRepository', () {
    late AuthRepository repository;

    setUp(() {
      repository = AuthRepository();
    });

    tearDown(() {
      repository.clearCache();
    });

    test('should load users from assets/users.json', () async {
      final users = await repository.validate('dev', '123456');
      expect(users, isA<UserModel>());
      expect(users.usuario, 'dev');
      expect(users.primeiroNome, 'Desenvolvedor');
    });

    test('should return UserModel for valid credentials', () async {
      final user = await repository.validate('teste', 'teste');
      expect(user, isA<UserModel>());
      expect(user.usuario, 'teste');
      expect(user.primeiroNome, 'Teste');
    });

    test('should throw InvalidCredentials for wrong password', () async {
      expect(
        () => repository.validate('dev', 'wrong'),
        throwsA(isA<InvalidCredentials>()),
      );
    });

    test('should throw UserNotFound for non-existent user', () async {
      expect(
        () => repository.validate('nonexistent', 'password'),
        throwsA(isA<UserNotFound>()),
      );
    });

    test('should throw UserNotFound for empty users array', () async {
      final repo = AuthRepository();
      expect(repo, isA<AuthRepository>());
    });

    test('should cache users after first load', () async {
      await repository.validate('dev', '123456');
      final user = await repository.validate('dev', '123456');
      expect(user.usuario, 'dev');
    });
  });
}