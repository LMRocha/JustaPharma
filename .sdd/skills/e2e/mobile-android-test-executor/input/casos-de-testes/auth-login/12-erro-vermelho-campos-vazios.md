# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 12: Validação da mensagem de erro em vermelho para campos obrigatórios vazios
**Tags:** `@negativo` `@ui` `@visual` `@regressao` `@validacao`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário deixa um ou ambos os campos obrigatórios vazios
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro na cor vermelha
* **E** a mensagem deve indicar claramente qual(is) campo(s) não foi(ram) preenchido(s)
* **E** a cor vermelha deve contrastar adequadamente com o fundo para acessibilidade