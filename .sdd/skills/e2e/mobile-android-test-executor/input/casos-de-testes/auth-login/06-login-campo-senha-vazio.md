# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 6: Tentativa de login com campo Senha vazio
**Tags:** `@negativo` `@regressao` `@funcional` `@validacao` `@borda`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário informa "joao.silva" no campo "Usuário"
* **E** o usuário deixa o campo "Senha" vazio
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro em coloração vermelha informando que o campo senha é obrigatório
* **E** o sistema deve permanecer na tela de login
* **E** o campo "Usuário" deve manter o valor informado