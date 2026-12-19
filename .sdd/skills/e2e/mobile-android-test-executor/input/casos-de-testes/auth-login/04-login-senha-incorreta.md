# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 4: Tentativa de login com senha incorreta para usuário existente
**Tags:** `@negativo` `@regressao` `@funcional` `@seguranca`

* **Dado** que o usuário está na tela de login
* **E** que o banco local contém um usuário com `usuario: "maria.santos"`, `senha: "senhaCorreta"`, `primeiro_nome: "Maria"`
* **Quando** o usuário informa "maria.santos" no campo "Usuário"
* **E** o usuário informa "senhaIncorreta" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve validar as credenciais contra o banco local
* **E** o sistema deve exibir mensagem de erro em coloração vermelha informando credenciais inválidas
* **E** o sistema deve permanecer na tela de login