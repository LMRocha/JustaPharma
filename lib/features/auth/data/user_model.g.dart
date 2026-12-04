// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      usuario: json['usuario'] as String,
      senha: json['senha'] as String,
      primeiroNome: json['primeiro_nome'] as String,
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'usuario': instance.usuario,
      'senha': instance.senha,
      'primeiro_nome': instance.primeiroNome,
    };
