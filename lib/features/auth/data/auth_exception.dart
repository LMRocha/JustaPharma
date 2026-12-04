/// Exceções de autenticação para tratamento tipado de erros.
/// Permite catch específico no Provider e mensagens amigáveis para UI.
sealed class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Credenciais inválidas (usuario/senha não conferem)
class InvalidCredentials extends AuthException {
  const InvalidCredentials() : super('Usuário ou senha inválidos');
}

/// Usuário não encontrado no banco local
class UserNotFound extends AuthException {
  const UserNotFound() : super('Usuário não encontrado');
}

/// Erro ao parsear o JSON do banco local
class JsonParseError extends AuthException {
  const JsonParseError(String details)
      : super('Erro ao ler banco de usuários: $details');
}

/// Campos obrigatórios vazios (validado antes de chamar repository)
class EmptyCredentials extends AuthException {
  const EmptyCredentials(String field)
      : super('$field é obrigatório');
}