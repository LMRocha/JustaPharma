import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

/// Modelo de dados do usuário para autenticação local.
/// Mapeia os campos do JSON (snake_case) para propriedades Dart (camelCase).
@JsonSerializable(fieldRename: FieldRename.snake)
class UserModel {
  const UserModel({
    required this.usuario,
    required this.senha,
    required this.primeiroNome,
  });

  /// Identificador único de login (ex: 'dev', 'teste')
  final String usuario;

  /// Senha em texto puro (TEMPORÁRIO - apenas para desenvolvimento)
  final String senha;

  /// Primeiro nome para saudação na Home (ex: 'Desenvolvedor', 'Teste')
  final String primeiroNome;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModel &&
          runtimeType == other.runtimeType &&
          usuario == other.usuario &&
          senha == other.senha &&
          primeiroNome == other.primeiroNome;

  @override
  int get hashCode => Object.hash(usuario, senha, primeiroNome);

  @override
  String toString() =>
      'UserModel(usuario: $usuario, primeiroNome: $primeiroNome)';
}