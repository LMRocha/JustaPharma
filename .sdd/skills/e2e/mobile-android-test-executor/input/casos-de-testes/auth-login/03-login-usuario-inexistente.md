# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 3: Tentativa de login com usuário inexistente no banco local
**Tags:** `@negativo` `@regressao` `@funcional` `@seguranca`

* **Dado** que o usuário está na tela de login
* **E** que o banco local não contém o usuário "usuario.inexistente"
* **Quando** o usuário informa "usuario.inexistente" no campo "Usuário"
* **E** o usuário informa "qualquersenha" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve validar as credenciais contra o banco local
* **E** o sistema deve exibir mensagem de erro em coloração vermelha informando credenciais inválidas
* **E** o sistema deve permanecer na tela de login
* **E** os campos de usuário e senha devem permanecer preenchidos (ou serem limpos conforme decisão de UX, mas mensagem de erro deve ser exibida)