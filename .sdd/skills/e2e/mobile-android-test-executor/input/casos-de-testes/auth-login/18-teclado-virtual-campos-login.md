# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 18: Teclado virtual adequado para campos de login
**Tags:** `@positivo` `@ui` `@usabilidade` `@regressao`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário toca no campo "Usuário"
* **Então** o teclado virtual deve exibir layout alfanumérico padrão
* **E** quando o usuário toca no campo "Senha"
* **Então** o teclado virtual deve exibir layout alfanumérico padrão
* **E** a ação "Próximo" ou "Enter" no teclado do campo Usuário deve mover foco para campo Senha
* **E** a ação "Ir" ou "Enter" no teclado do campo Senha deve acionar o botão "Log In"