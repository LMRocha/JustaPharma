import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/auth_repository.dart';
import '../data/auth_exception.dart';
import '../data/user_model.dart';

/// Estados possíveis da autenticação.
sealed class AuthState {
  const AuthState();
}

/// Estado inicial - aguardando entrada do usuário
class AuthIdle extends AuthState {
  const AuthIdle();
}

/// Estado de carregamento - validação em andamento
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Estado autenticado - login bem-sucedido
class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);

  final UserModel user;
}

/// Estado de erro - falha na autenticação
class AuthError extends AuthState {
  const AuthError(this.message);

  final String message;
}

/// Provider do AuthRepository para injeção de dependência.
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

/// Notifier que gerencia o estado de autenticação.
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._repository) : super(const AuthIdle());

  final AuthRepository _repository;

  /// Realiza login validando credenciais via repository.
  /// Transições: idle → loading → authenticated(user) | error(message)
  Future<void> login(String usuario, String senha) async {
    // Validação client-side: campos vazios
    if (usuario.trim().isEmpty) {
      state = const AuthError('Usuário é obrigatório');
      return;
    }
    if (senha.isEmpty) {
      state = const AuthError('Senha é obrigatória');
      return;
    }

    state = const AuthLoading();

    try {
      final user = await _repository.validate(usuario.trim(), senha);
      state = AuthAuthenticated(user);
    } on AuthException catch (e) {
      state = AuthError(e.message);
    } catch (e) {
      state = AuthError('Erro inesperado: $e');
    }
  }

  /// Realiza logout retornando ao estado idle.
  void logout() {
    state = const AuthIdle();
  }
}

/// Provider principal de autenticação (StateNotifierProvider).
/// Expõe AuthState e permite chamar notifier.login()/logout().
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});