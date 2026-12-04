import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'user_model.dart';
import 'auth_exception.dart';

/// Repository responsável pela validação de credenciais contra o banco local (assets/users.json).
/// Sem dependências de UI/Flutter widgets (apenas rootBundle para assets).
class AuthRepository {
  static const _assetPath = 'assets/users.json';
  List<UserModel>? _cachedUsers;

  /// Valida credenciais contra o JSON local.
  /// Retorna [UserModel] se válido, lança [AuthException] caso contrário.
  Future<UserModel> validate(String usuario, String senha) async {
    final users = await _loadUsers();

    if (users.isEmpty) {
      throw const UserNotFound();
    }

    for (final user in users) {
      if (user.usuario == usuario) {
        if (user.senha == senha) {
          return user;
        } else {
          throw const InvalidCredentials();
        }
      }
    }

    throw const UserNotFound();
  }

  /// Carrega usuários do assets/users.json com cache em memória.
  Future<List<UserModel>> _loadUsers() async {
    if (_cachedUsers != null) {
      return _cachedUsers!;
    }

    try {
      final jsonString = await rootBundle.loadString(_assetPath);
      final Map<String, dynamic> jsonMap = jsonDecode(jsonString);

      final List<dynamic> usersJson = jsonMap['users'] as List<dynamic>? ?? [];

      if (usersJson.isEmpty) {
        throw const JsonParseError('Array "users" vazio ou ausente');
      }

      _cachedUsers = usersJson
          .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return _cachedUsers!;
    } on FormatException catch (e) {
      throw JsonParseError('JSON malformado: $e');
    } catch (e) {
      if (e.toString().contains('Asset') || e.toString().contains('asset')) {
        throw JsonParseError('Asset não encontrado: $e');
      }
      throw JsonParseError('Erro inesperado: $e');
    }
  }

  /// Limpa cache (útil para testes)
  void clearCache() {
    _cachedUsers = null;
  }
}