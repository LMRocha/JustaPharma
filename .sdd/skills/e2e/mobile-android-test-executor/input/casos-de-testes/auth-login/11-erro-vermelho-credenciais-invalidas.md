# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 11: Validação da mensagem de erro em vermelho para credenciais inválidas
**Tags:** `@negativo` `@ui` `@visual` `@regressao` `@funcional`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário informa credenciais inválidas (usuário inexistente ou senha incorreta)
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro na cor vermelha (ex: `#FF0000`, `#DC2626`, ou vermelho Material Design)
* **E** a mensagem de erro deve ser legível e posicionada de forma visível (próxima aos campos ou em snackbar/toast)
* **E** a cor vermelha deve contrastar adequadamente com o fundo para acessibilidade