# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 17: Campo de senha com mascaramento de caracteres
**Tags:** `@positivo` `@ui` `@seguranca` `@regressao`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário digita caracteres no campo "Senha"
* **Então** cada caractere digitado deve ser mascarado (ex: • ou ●)
* **E** o texto real não deve ser visível em nenhum momento durante a digitação
* **E** opcionalmente, pode haver botão de "Mostrar/Ocultar senha" (se implementado, deve funcionar corretamente)